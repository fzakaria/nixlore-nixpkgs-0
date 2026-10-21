From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano: 9.2 -> 9.3
Date: Wed, 21 Oct 2026 20:43:02 +0000
Message-ID: <576988.c6326118138@nixpkgs.nixlore.dev>
In-Reply-To: <576988@nixpkgs.nixlore.dev>
References: <576988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576988#issuecomment-6326118138
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 576988`
Commit: `8b7c4dec8f8c14e969797166d2b698bd92d45489`

---
### `x86_64-linux`

  ⏩ 8 packages marked as broken and skipped:

- tests.hardeningFlags-clang.allExplicitDisabledRelRO
- tests.hardeningFlags-clang.fortify3ExplicitEnabled
- tests.hardeningFlags-clang.relROExplicitDisabled
- tests.hardeningFlags-clang.stackClashProtectionExplicitEnabled
- tests.hardeningFlags-gcc.allExplicitDisabledRelRO
- tests.hardeningFlags-gcc.relROExplicitDisabled
- tests.hardeningFlags.allExplicitDisabledRelRO
- tests.hardeningFlags.relROExplicitDisabled

  ⏩ 1 package blacklisted:

- tests.nixos-functions.nixos-test

  ✅ 107 packages built:

- cabal2nix
- tattoy
- tests.hardeningFlags-clang.allExplicitDisabledBindNow
- tests.hardeningFlags-clang.allExplicitDisabledFortify
- tests.hardeningFlags-clang.allExplicitDisabledStackClashProtection
- tests.hardeningFlags-clang.allExplicitDisabledStackProtector
- tests.hardeningFlags-clang.bindNowExplicitDisabled
- tests.hardeningFlags-clang.bindNowExplicitEnabled
- tests.hardeningFlags-clang.fortify1ExplicitDisabledCmdlineEnabled
- tests.hardeningFlags-clang.fortify1ExplicitEnabledCmdlineDisabled
- tests.hardeningFlags-clang.fortify3EnabledEnvEnablesFortify1
- tests.hardeningFlags-clang.fortify3ExplicitDisabled
- tests.hardeningFlags-clang.fortify3ExplicitDisabledDoesntDisableFortify
- tests.hardeningFlags-clang.fortify3StdenvUnsupp
- cvsps
- tests.hardeningFlags-clang.fortify3StdenvUnsuppDoesntUnsuppFortify1
- tests.hardeningFlags-clang.fortifyExplicitDisabled
- tests.hardeningFlags-clang.fortifyExplicitDisabledDisablesFortify3
- tests.hardeningFlags-clang.fortifyExplicitEnabled
- tests.hardeningFlags-clang.fortifyStdenvUnsupp
- tests.hardeningFlags-clang.fortifyStdenvUnsuppUnsupportsFortify3
- tests.hardeningFlags-clang.pieAlwaysEnabled
- tests.hardeningFlags-clang.relROExplicitEnabled
- tests.hardeningFlags-clang.sfa1EnabledEnvDoesntEnableSfa3
- nix-prefetch-cvs
- tests.hardeningFlags-clang.sfa1StdenvUnsupp
- tests.hardeningFlags-clang.sfa1explicitDisabled
- nano
- tests.hardeningFlags-clang.fortifyEnabledEnvDoesntEnableFortify3
- tests.hardeningFlags-clang.sfa3EnabledEnvEnablesSfa1
- cvsq
- debian-devscripts
- nix-prefetch-scripts
- cvs
- tests.hardeningFlags-clang.sfa3StdenvUnsupp
- cvs-fast-export
- tests.hardeningFlags-clang.stackClashProtectionExplicitDisabled
- tests.hardeningFlags-clang.sfa3explicitDisabledDoesntDisableSfa1
- tests.hardeningFlags-clang.stackProtectorExplicitEnabled
- tests.hardeningFlags-clang.sfa1explicitEnabledDoesntProtectDefLen1
- tests.hardeningFlags-clang.sfa3explicitEnabledProtectsDefLen1
- tests.hardeningFlags-clang.stackProtectorReenabledFromAllEnv
- tests.hardeningFlags-clang.stackProtectorReenabledEnv
- git-buildpackage
- tests.hardeningFlags-clang.stackClashProtectionStdenvUnsupp
- tests.hardeningFlags-clang.sfa3StdenvUnsuppDoesntUnsuppSfa1
- tests.hardeningFlags-clang.sfa3explicitEnabledDoesntProtectCorrectFlex
- tests.hardeningFlags-clang.sfa1StdenvUnsuppUnsupportsSfa3
- tests.hardeningFlags.bindNowExplicitDisabled (tests.hardeningFlags-gcc.bindNowExplicitDisabled)
- tests.hardeningFlags.allExplicitDisabledBindNow (tests.hardeningFlags-gcc.allExplicitDisabledBindNow)
- tests.hardeningFlags.fortify1ExplicitDisabledCmdlineEnabled (tests.hardeningFlags-gcc.fortify1ExplicitDisabledCmdlineEnabled)
- tests.hardeningFlags.fortify1ExplicitEnabledCmdlineDisabled (tests.hardeningFlags-gcc.fortify1ExplicitEnabledCmdlineDisabled)
- tests.hardeningFlags-clang.stackProtectorExplicitDisabled
- tests.hardeningFlags-clang.sfa1explicitDisabledDisablesSfa3
- tests.hardeningFlags.allExplicitDisabledFortify (tests.hardeningFlags-gcc.allExplicitDisabledFortify)
- tests.hardeningFlags.fortify3ExplicitEnabled (tests.hardeningFlags-gcc.fortify3ExplicitEnabled)
- tests.hardeningFlags.allExplicitDisabledStackProtector (tests.hardeningFlags-gcc.allExplicitDisabledStackProtector)
- tests.hardeningFlags.fortify3StdenvUnsuppDoesntUnsuppFortify1 (tests.hardeningFlags-gcc.fortify3StdenvUnsuppDoesntUnsuppFortify1)
- tests.hardeningFlags.fortify3StdenvUnsupp (tests.hardeningFlags-gcc.fortify3StdenvUnsupp)
- tests.hardeningFlags.fortifyExplicitDisabled (tests.hardeningFlags-gcc.fortifyExplicitDisabled)
- tests.hardeningFlags.bindNowExplicitEnabled (tests.hardeningFlags-gcc.bindNowExplicitEnabled)
- tests.hardeningFlags.fortifyExplicitEnabled (tests.hardeningFlags-gcc.fortifyExplicitEnabled)
- tests.hardeningFlags.fortify3ExplicitDisabled (tests.hardeningFlags-gcc.fortify3ExplicitDisabled)
- tests.hardeningFlags.fortifyEnabledEnvDoesntEnableFortify3 (tests.hardeningFlags-gcc.fortifyEnabledEnvDoesntEnableFortify3)
- tests.hardeningFlags.pieAlwaysEnabled (tests.hardeningFlags-gcc.pieAlwaysEnabled)
- tests.hardeningFlags-clang.stackProtectorStdenvUnsupp
- tests.hardeningFlags.relROExplicitEnabled (tests.hardeningFlags-gcc.relROExplicitEnabled)
- tests.hardeningFlags-clang.stackProtectorUnsupportedEnabledEnv
- tests.hardeningFlags.allExplicitDisabledStackClashProtection (tests.hardeningFlags-gcc.allExplicitDisabledStackClashProtection)
- tests.hardeningFlags.sfa1explicitDisabled (tests.hardeningFlags-gcc.sfa1explicitDisabled)
- tests.hardeningFlags.fortifyExplicitDisabledDisablesFortify3 (tests.hardeningFlags-gcc.fortifyExplicitDisabledDisablesFortify3)
- tests.hardeningFlags.sfa1explicitEnabled (tests.hardeningFlags-gcc.sfa1explicitEnabled)
- tests.hardeningFlags-clang.sfa1explicitEnabled
- tests.hardeningFlags-clang.stackProtectorRedisabledEnv
- tests.hardeningFlags.sfa1StdenvUnsupp (tests.hardeningFlags-gcc.sfa1StdenvUnsupp)
- tests.hardeningFlags.fortifyStdenvUnsuppUnsupportsFortify3 (tests.hardeningFlags-gcc.fortifyStdenvUnsuppUnsupportsFortify3)
- tests.hardeningFlags.fortify3EnabledEnvEnablesFortify1 (tests.hardeningFlags-gcc.fortify3EnabledEnvEnablesFortify1)
- tests.hardeningFlags.fortify3ExplicitDisabledDoesntDisableFortify (tests.hardeningFlags-gcc.fortify3ExplicitDisabledDoesntDisableFortify)
- tests.hardeningFlags.sfa3explicitDisabledDoesntDisableSfa1 (tests.hardeningFlags-gcc.sfa3explicitDisabledDoesntDisableSfa1)
- tests.hardeningFlags.sfa3explicitEnabledDoesntProtectCorrectFlex (tests.hardeningFlags-gcc.sfa3explicitEnabledDoesntProtectCorrectFlex)
- tests.hardeningFlags.sfa1StdenvUnsuppUnsupportsSfa3 (tests.hardeningFlags-gcc.sfa1StdenvUnsuppUnsupportsSfa3)
- tests.hardeningFlags.sfa1explicitDisabledDisablesSfa3 (tests.hardeningFlags-gcc.sfa1explicitDisabledDisablesSfa3)
- tests.hardeningFlags.stackProtectorExplicitDisabled (tests.hardeningFlags-gcc.stackProtectorExplicitDisabled)
- tests.hardeningFlags.sfa1explicitEnabledDoesntProtectDefLen1 (tests.hardeningFlags-gcc.sfa1explicitEnabledDoesntProtectDefLen1)
- tests.hardeningFlags.stackProtectorRedisabledEnv (tests.hardeningFlags-gcc.stackProtectorRedisabledEnv)
- tests.hardeningFlags.stackProtectorReenabledEnv (tests.hardeningFlags-gcc.stackProtectorReenabledEnv)
- tests.hardeningFlags.stackClashProtectionStdenvUnsupp (tests.hardeningFlags-gcc.stackClashProtectionStdenvUnsupp)
- tests.hardeningFlags.stackClashProtectionExplicitDisabled (tests.hardeningFlags-gcc.stackClashProtectionExplicitDisabled)
- tests.hardeningFlags.stackProtectorReenabledFromAllEnv (tests.hardeningFlags-gcc.stackProtectorReenabledFromAllEnv)
- luarocks-packages-updater
- tests.hardeningFlags.fortifyStdenvUnsupp (tests.hardeningFlags-gcc.fortifyStdenvUnsupp)
- nix-update-source
- tests.hardeningFlags.sfa3explicitEnabledProtectsDefLen1 (tests.hardeningFlags-gcc.sfa3explicitEnabledProtectsDefLen1)
- tests.hardeningFlags.sfa1EnabledEnvDoesntEnableSfa3 (tests.hardeningFlags-gcc.sfa1EnabledEnvDoesntEnableSfa3)
- tests.hardeningFlags.sfa3EnabledEnvEnablesSfa1 (tests.hardeningFlags-gcc.sfa3EnabledEnvEnablesSfa1)
- tests.hardeningFlags.stackClashProtectionExplicitEnabled (tests.hardeningFlags-gcc.stackClashProtectionExplicitEnabled)
- tests.hardeningFlags.stackProtectorStdenvUnsupp (tests.hardeningFlags-gcc.stackProtectorStdenvUnsupp)
- tests.hardeningFlags.stackProtectorExplicitEnabled (tests.hardeningFlags-gcc.stackProtectorExplicitEnabled)
- tests.hardeningFlags.stackProtectorUnsupportedEnabledEnv (tests.hardeningFlags-gcc.stackProtectorUnsupportedEnabledEnv)
- tests.hardeningFlags.sfa3StdenvUnsuppDoesntUnsuppSfa1 (tests.hardeningFlags-gcc.sfa3StdenvUnsuppDoesntUnsuppSfa1)
- tests.hardeningFlags.sfa3StdenvUnsupp (tests.hardeningFlags-gcc.sfa3StdenvUnsupp)
- crip
- ikiwiki-full
- tests.trivial-builders.references
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.testers.nixosTest-example
- tests.testers.lycheeLinkCheck.network
