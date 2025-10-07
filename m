From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {cc-wrapper,bintools-wrapper}: drop pie hardening flag
Date: Tue, 07 Oct 2025 18:43:35 +0000
Message-ID: <442510.c3378209847@nixpkgs.nixlore.dev>
In-Reply-To: <442510@nixpkgs.nixlore.dev>
References: <442510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442510#issuecomment-3378209847
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 442510 --package tests.hardeningFlags-gcc --package tests.hardeningFlags-clang --package tests.hardeningFlags`
Commit: `4284a14ef78f372ad11a698ec1bb3c29e8a39dc7`

---
### `x86_64-linux`

  :white_check_mark: 131 packages built:

- tests.hardeningFlags-clang.allExplicitDisabledBindNow
- tests.hardeningFlags-clang.allExplicitDisabledFortify
- tests.hardeningFlags-clang.allExplicitDisabledShadowStack
- tests.hardeningFlags-clang.allExplicitDisabledStackClashProtection
- tests.hardeningFlags-clang.allExplicitDisabledStackProtector
- tests.hardeningFlags-clang.bindNowExplicitDisabled
- tests.hardeningFlags-clang.bindNowExplicitEnabled
- tests.hardeningFlags-clang.fortify1ExplicitDisabledCmdlineEnabled
- tests.hardeningFlags-clang.fortify1ExplicitDisabledCmdlineEnabledExecTest
- tests.hardeningFlags-clang.fortify1ExplicitEnabledCmdlineDisabled
- tests.hardeningFlags-clang.fortify1ExplicitEnabledCmdlineDisabledNoWarn
- tests.hardeningFlags-clang.fortify1ExplicitEnabledExecTest
- tests.hardeningFlags-clang.fortify3EnabledEnvEnablesFortify1
- tests.hardeningFlags-clang.fortify3EnabledEnvEnablesFortify1ExecTest
- tests.hardeningFlags-clang.fortify3ExplicitDisabled
- tests.hardeningFlags-clang.fortify3ExplicitDisabledDoesntDisableFortify
- tests.hardeningFlags-clang.fortify3StdenvUnsupp
- tests.hardeningFlags-clang.fortify3StdenvUnsuppDoesntUnsuppFortify1
- tests.hardeningFlags-clang.fortify3StdenvUnsuppDoesntUnsuppFortify1ExecTest
- tests.hardeningFlags-clang.fortifyEnabledEnvDoesntEnableFortify3
- tests.hardeningFlags-clang.fortifyExplicitDisabled
- tests.hardeningFlags-clang.fortifyExplicitDisabledDisablesFortify3
- tests.hardeningFlags-clang.fortifyExplicitEnabled
- tests.hardeningFlags-clang.fortifyExplicitEnabledExecTest
- tests.hardeningFlags-clang.fortifyStdenvUnsupp
- tests.hardeningFlags-clang.fortifyStdenvUnsuppUnsupportsFortify3
- tests.hardeningFlags-clang.glibcxxassertionsExplicitDisabled
- tests.hardeningFlags-clang.glibcxxassertionsExplicitEnabled
- tests.hardeningFlags-clang.glibcxxassertionsStdenvUnsupp
- tests.hardeningFlags-clang.pieAlwaysEnabled
- tests.hardeningFlags-clang.relROExplicitEnabled
- tests.hardeningFlags-clang.sfa1EnabledEnvDoesntEnableSfa3
- tests.hardeningFlags-clang.sfa1StdenvUnsupp
- tests.hardeningFlags-clang.sfa1StdenvUnsuppUnsupportsSfa3
- tests.hardeningFlags-clang.sfa1explicitDisabled
- tests.hardeningFlags-clang.sfa1explicitDisabledDisablesSfa3
- tests.hardeningFlags-clang.sfa1explicitDisabledDisablesSfa3ExecTest
- tests.hardeningFlags-clang.sfa1explicitDisabledExecTest
- tests.hardeningFlags-clang.sfa1explicitEnabled
- tests.hardeningFlags-clang.sfa1explicitEnabledDoesntProtectDefLen1
- tests.hardeningFlags-clang.sfa1explicitEnabledDoesntProtectDefLen1ExecTest
- tests.hardeningFlags-clang.sfa1explicitEnabledExecTest
- tests.hardeningFlags-clang.sfa3EnabledEnvEnablesSfa1
- tests.hardeningFlags-clang.sfa3EnabledEnvEnablesSfa1ExecTest
- tests.hardeningFlags-clang.sfa3StdenvUnsupp
- tests.hardeningFlags-clang.sfa3StdenvUnsuppDoesntUnsuppSfa1
- tests.hardeningFlags-clang.sfa3StdenvUnsuppDoesntUnsuppSfa1ExecTest
- tests.hardeningFlags-clang.sfa3explicitDisabledDoesntDisableSfa1
- tests.hardeningFlags-clang.sfa3explicitDisabledDoesntDisableSfa1ExecTest
- tests.hardeningFlags-clang.sfa3explicitEnabledDoesntProtectCorrectFlex
- tests.hardeningFlags-clang.sfa3explicitEnabledDoesntProtectCorrectFlexExecTest
- tests.hardeningFlags-clang.sfa3explicitEnabledProtectsDefLen1
- tests.hardeningFlags-clang.sfa3explicitEnabledProtectsDefLen1ExecTest
- tests.hardeningFlags-clang.shadowStackExplicitDisabled
- tests.hardeningFlags-clang.shadowStackExplicitEnabled
- tests.hardeningFlags-clang.stackClashProtectionExplicitDisabled
- tests.hardeningFlags-clang.stackClashProtectionStdenvUnsupp
- tests.hardeningFlags-clang.stackProtectorExplicitDisabled
- tests.hardeningFlags-clang.stackProtectorExplicitEnabled
- tests.hardeningFlags-clang.stackProtectorRedisabledEnv
- tests.hardeningFlags-clang.stackProtectorReenabledEnv
- tests.hardeningFlags-clang.stackProtectorReenabledFromAllEnv
- tests.hardeningFlags-clang.stackProtectorStdenvUnsupp
- tests.hardeningFlags-clang.stackProtectorUnsupportedEnabledEnv
- tests.hardeningFlags.allExplicitDisabledBindNow
- tests.hardeningFlags.allExplicitDisabledFortify
- tests.hardeningFlags.allExplicitDisabledShadowStack
- tests.hardeningFlags.allExplicitDisabledStackClashProtection
- tests.hardeningFlags.allExplicitDisabledStackProtector
- tests.hardeningFlags.bindNowExplicitDisabled
- tests.hardeningFlags.bindNowExplicitEnabled
- tests.hardeningFlags.fortify1ExplicitDisabledCmdlineEnabled
- tests.hardeningFlags.fortify1ExplicitDisabledCmdlineEnabledExecTest
- tests.hardeningFlags.fortify1ExplicitEnabledCmdlineDisabled
- tests.hardeningFlags.fortify1ExplicitEnabledCmdlineDisabledNoWarn
- tests.hardeningFlags.fortify1ExplicitEnabledExecTest
- tests.hardeningFlags.fortify3EnabledEnvEnablesFortify1
- tests.hardeningFlags.fortify3EnabledEnvEnablesFortify1ExecTest
- tests.hardeningFlags.fortify3ExplicitDisabled
- tests.hardeningFlags.fortify3ExplicitDisabledDoesntDisableFortify
- tests.hardeningFlags.fortify3ExplicitEnabled
- tests.hardeningFlags.fortify3ExplicitEnabledExecTest
- tests.hardeningFlags.fortify3StdenvUnsupp
- tests.hardeningFlags.fortify3StdenvUnsuppDoesntUnsuppFortify1
- tests.hardeningFlags.fortify3StdenvUnsuppDoesntUnsuppFortify1ExecTest
- tests.hardeningFlags.fortifyEnabledEnvDoesntEnableFortify3
- tests.hardeningFlags.fortifyExplicitDisabled
- tests.hardeningFlags.fortifyExplicitDisabledDisablesFortify3
- tests.hardeningFlags.fortifyExplicitEnabled
- tests.hardeningFlags.fortifyExplicitEnabledExecTest
- tests.hardeningFlags.fortifyStdenvUnsupp
- tests.hardeningFlags.fortifyStdenvUnsuppUnsupportsFortify3
- tests.hardeningFlags.glibcxxassertionsExplicitDisabled
- tests.hardeningFlags.glibcxxassertionsExplicitEnabled
- tests.hardeningFlags.glibcxxassertionsStdenvUnsupp
- tests.hardeningFlags.pieAlwaysEnabled
- tests.hardeningFlags.relROExplicitEnabled
- tests.hardeningFlags.sfa1EnabledEnvDoesntEnableSfa3
- tests.hardeningFlags.sfa1StdenvUnsupp
- tests.hardeningFlags.sfa1StdenvUnsuppUnsupportsSfa3
- tests.hardeningFlags.sfa1explicitDisabled
- tests.hardeningFlags.sfa1explicitDisabledDisablesSfa3
- tests.hardeningFlags.sfa1explicitDisabledDisablesSfa3ExecTest
- tests.hardeningFlags.sfa1explicitDisabledExecTest
- tests.hardeningFlags.sfa1explicitEnabled
- tests.hardeningFlags.sfa1explicitEnabledDoesntProtectDefLen1
- tests.hardeningFlags.sfa1explicitEnabledDoesntProtectDefLen1ExecTest
- tests.hardeningFlags.sfa1explicitEnabledExecTest
- tests.hardeningFlags.sfa3EnabledEnvEnablesSfa1
- tests.hardeningFlags.sfa3EnabledEnvEnablesSfa1ExecTest
- tests.hardeningFlags.sfa3StdenvUnsupp
- tests.hardeningFlags.sfa3StdenvUnsuppDoesntUnsuppSfa1
- tests.hardeningFlags.sfa3StdenvUnsuppDoesntUnsuppSfa1ExecTest
- tests.hardeningFlags.sfa3explicitDisabledDoesntDisableSfa1
- tests.hardeningFlags.sfa3explicitDisabledDoesntDisableSfa1ExecTest
- tests.hardeningFlags.sfa3explicitEnabledDoesntProtectCorrectFlex
- tests.hardeningFlags.sfa3explicitEnabledDoesntProtectCorrectFlexExecTest
- tests.hardeningFlags.sfa3explicitEnabledProtectsDefLen1
- tests.hardeningFlags.sfa3explicitEnabledProtectsDefLen1ExecTest
- tests.hardeningFlags.shadowStackExplicitDisabled
- tests.hardeningFlags.shadowStackExplicitEnabled
- tests.hardeningFlags.stackClashProtectionExplicitDisabled
- tests.hardeningFlags.stackClashProtectionExplicitEnabled
- tests.hardeningFlags.stackClashProtectionStdenvUnsupp
- tests.hardeningFlags.stackProtectorExplicitDisabled
- tests.hardeningFlags.stackProtectorExplicitEnabled
- tests.hardeningFlags.stackProtectorRedisabledEnv
- tests.hardeningFlags.stackProtectorReenabledEnv
- tests.hardeningFlags.stackProtectorReenabledFromAllEnv
- tests.hardeningFlags.stackProtectorStdenvUnsupp
- tests.hardeningFlags.stackProtectorUnsupportedEnabledEnv
