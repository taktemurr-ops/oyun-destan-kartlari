import 'package:flutter_test/flutter_test.dart';
import 'package:oyun_destan_kartlari/oyun_destan_kartlari.dart';
import 'package:studio_core/core/level_plan.dart';

void main() {
  test('33 dilde ad ve anlatım', () {
    expect(destanKartlariConfig.title.length, 33);
    expect(destanKartlariConfig.tagline.length, 33);
    for (final s in destanKartlariConfig.tutorial) {
      expect(s.text.length, 33);
      expect(s.text.every((x) => x.trim().isNotEmpty), isTrue);
    }
    expect(destanKartlariConfig.gameId, destanKartlariId);
    expect(destanKartlariRules.gameId, destanKartlariId);
  });

  test('bölümler kurulur ve doğrulanır', timeout: const Timeout(Duration(minutes: 10)), () {
    expect(destanKartlariRules.levelCount, 100000);
    final planner = LevelPlanner(gameId: destanKartlariId, optionalMechanics: destanKartlariRules.optionalMechanics);
    for (final lv in [1, 2, 3, 5, 10, 77, 1500, 33333, 99999]) {
      expect(destanKartlariRules.build(planner.spec(lv)).validation.ok, isTrue, reason: 'bölüm $lv');
    }
  });
}
