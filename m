From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: add support for `libcxxhardeningfast` & `libcxxhardeningextensive` hardening flags
Date: Tue, 07 Oct 2025 16:22:41 +0000
Message-ID: <442945.c3377639553@nixpkgs.nixlore.dev>
In-Reply-To: <442945@nixpkgs.nixlore.dev>
References: <442945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442945#issuecomment-3377639553
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 442945 --package tests.hardeningFlags-clang --package tests.hardeningFlags-gcc --package tests.hardeningFlags`
Commit: `825000a165903d3a6ed19f937e7666b8cc6ab357`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- tests.hardeningFlags-clang.allExplicitDisabledPie
- tests.hardeningFlags-clang.pieExplicitDisabled
- tests.hardeningFlags.allExplicitDisabledPie
- tests.hardeningFlags.pieExplicitDisabled

  :white_check_mark: 135 packages built:

- tests.hardeningFlags-clang.allExplicitDisabledBindNow
- tests.hardeningFlags-clang.allExplicitDisabledFortify
- tests.hardeningFlags-clang.allExplicitDisabledGlibcxxAssertions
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
- tests.hardeningFlags-clang.pieExplicitEnabled
- tests.hardeningFlags-clang.pieExplicitEnabledStructuredAttrs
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
- tests.hardeningFlags.allExplicitDisabledGlibcxxAssertions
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
- tests.hardeningFlags.pieExplicitEnabled
- tests.hardeningFlags.pieExplicitEnabledStructuredAttrs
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

---

Error logs: `x86_64-linux`

tests.hardeningFlags-clang.allExplicitDisabledPie
<pre>/nix/store/w87zpnsf6276k5mgwj0xxqxn9am9mvkj-test-bin/bin/test-bin:
 Position Independent Executable: yes
 Stack protected: no, not found! (ignored)
 Fortify Source functions: no, only unprotected functions found! (ignored)
 Read-only relocations: yes
 Immediate binding: no, not found! (ignored)
 Stack clash protection: unknown, no -fstack-clash-protection instructions found
 Control flow integrity: no, not found! (ignored)
 Branch Protection: no, not found! (ignored)
ERROR: Expected hardening-check to fail, but it passed!</pre>

tests.hardeningFlags-clang.pieExplicitDisabled
<pre>/nix/store/s7amxm64f86k41nvcanzw2rn1flpwcyf-test-bin/bin/test-bin:
 Position Independent Executable: yes
 Stack protected: yes
 Fortify Source functions: yes
 Read-only relocations: yes
 Immediate binding: yes
 Stack clash protection: unknown, no -fstack-clash-protection instructions found
 Control flow integrity: no, not found! (ignored)
 Branch Protection: no, not found! (ignored)
ERROR: Expected hardening-check to fail, but it passed!</pre>

tests.hardeningFlags.allExplicitDisabledPie
<pre>/nix/store/prf72qwz767swbi77fbm6fbk55aygpai-test-bin/bin/test-bin:
 Position Independent Executable: yes
 Stack protected: no, not found! (ignored)
 Fortify Source functions: no, only unprotected functions found! (ignored)
 Read-only relocations: yes
 Immediate binding: no, not found! (ignored)
 Stack clash protection: unknown, no -fstack-clash-protection instructions found
 Control flow integrity: no, not found! (ignored)
 Branch Protection: no, not found! (ignored)
ERROR: Expected hardening-check to fail, but it passed!</pre>

tests.hardeningFlags.pieExplicitDisabled
<pre>/nix/store/z18i8h0bshfrswp0bmmfhyypzrxk6v07-test-bin/bin/test-bin:
 Position Independent Executable: yes
 Stack protected: yes
 Fortify Source functions: yes
 Read-only relocations: yes
 Immediate binding: yes
 Stack clash protection: unknown, no -fstack-clash-protection instructions found
 Control flow integrity: no, not found! (ignored)
 Branch Protection: no, not found! (ignored)
ERROR: Expected hardening-check to fail, but it passed!</pre>
