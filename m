From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsStatic.tomlplusplus
Date: Wed, 26 Aug 2026 11:27:03 +0000
Message-ID: <556703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/556703
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

```
nix build nixpkgs#pkgsStatic.tomlplusplus
```

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
ninja: no work to do.
mesonCheckPhase flags: --timeout-multiplier=0
[1-4/9] 🌑 tomlplusplus:tests - it_IT.utf8                 0s
[K1/9 tomlplusplus:tests - en_US.utf8        [1;31mFAIL          [0m  0.11s   killed by signal 6 SIGABRT
[1;31m>>> [0mASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 LC_ALL=en_US.utf8 MESON_TEST_ITERATION=1 MALLOC_PERTURB_=205 MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 /build/source/build/tests/tomlplusplus_tests
 ✀  
[1;36mstderr:[0m
terminate called after throwing an instance of 'std::runtime_error'
  what():  locale::facet::_S_create_c_locale name not valid


[2-4/9] 🌒 tomlplusplus:tests - it_IT.utf8                 0s
[K[2-5/9] 🌓 tomlplusplus:tests - it_IT.utf8                 0s
[K2/9 tomlplusplus:tests - ja_JP.utf8        [1;31mFAIL          [0m  0.12s   killed by signal 6 SIGABRT
[1;31m>>> [0mASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 MESON_TEST_ITERATION=1 MALLOC_PERTURB_=141 MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 LC_ALL=ja_JP.utf8 UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 /build/source/build/tests/tomlplusplus_tests
 ✀  
[1;36mstderr:[0m
terminate called after throwing an instance of 'std::runtime_error'
  what():  locale::facet::_S_create_c_locale name not valid


[3-5/9] 🌔 tomlplusplus:tests - it_IT.utf8                 0s
[K[3-6/9] 🌕 tomlplusplus:tests - it_IT.utf8                 0s
[K3/9 tomlplusplus:tests - it_IT.utf8        [1;31mFAIL          [0m  0.14s   killed by signal 6 SIGABRT
[1;31m>>> [0mASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 MESON_TEST_ITERATION=1 LC_ALL=it_IT.utf8 MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 MALLOC_PERTURB_=166 /build/source/build/tests/tomlplusplus_tests
 ✀  
[1;36mstderr:[0m
terminate called after throwing an instance of 'std::runtime_error'
  what():  locale::facet::_S_create_c_locale name not valid


[4-6/9] 🌖 tomlplusplus:tests - fi_FI.utf8                 0s
[K[4-7/9] 🌗 tomlplusplus:tests - fi_FI.utf8                 0s
[K4/9 tomlplusplus:tests - C                 [1;32mOK            [0m  0.15s
[5-7/9] 🌘 tomlplusplus:tests - fi_FI.utf8                 0s
[K[5-8/9] 🌑 tomlplusplus:tests - fi_FI.utf8                 0s
[K5/9 tomlplusplus:tests - tr_TR.utf8        [1;31mFAIL          [0m  0.14s   killed by signal 6 SIGABRT
[1;31m>>> [0mASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 MALLOC_PERTURB_=243 MESON_TEST_ITERATION=1 LC_ALL=tr_TR.utf8 MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 /build/source/build/tests/tomlplusplus_tests
 ✀  
[1;36mstderr:[0m
terminate called after throwing an instance of 'std::runtime_error'
  what():  locale::facet::_S_create_c_locale name not valid


[6-8/9] 🌒 tomlplusplus:tests - fi_FI.utf8                 0s
[K[6-9/9] 🌓 tomlplusplus:tests - fi_FI.utf8                 0s
[K6/9 tomlplusplus:tests - fr_FR.utf8        [1;31mFAIL          [0m  0.11s   killed by signal 6 SIGABRT
[1;31m>>> [0mASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 MALLOC_PERTURB_=235 MESON_TEST_ITERATION=1 LC_ALL=fr_FR.utf8 MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 /build/source/build/tests/tomlplusplus_tests
 ✀  
[1;36mstderr:[0m
terminate called after throwing an instance of 'std::runtime_error'
  what():  locale::facet::_S_create_c_locale name not valid


[7-9/9] 🌔 tomlplusplus:tests - fi_FI.utf8                 0s
[K7/9 tomlplusplus:tests - fi_FI.utf8        [1;31mFAIL          [0m  0.13s   killed by signal 6 SIGABRT
[1;31m>>> [0mASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 MALLOC_PERTURB_=114 MESON_TEST_ITERATION=1 LC_ALL=fi_FI.utf8 MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 /build/source/build/tests/tomlplusplus_tests
 ✀  
[1;36mstderr:[0m
terminate called after throwing an instance of 'std::runtime_error'
  what():  locale::facet::_S_create_c_locale name not valid


[8-9/9] 🌕 tomlplusplus:tests - de_DE.utf8                 0s
[K8/9 tomlplusplus:tests - zh_CN.utf8        [1;31mFAIL          [0m  0.12s   killed by signal 6 SIGABRT
[1;31m>>> [0mASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 MALLOC_PERTURB_=100 MESON_TEST_ITERATION=1 LC_ALL=zh_CN.utf8 MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 /build/source/build/tests/tomlplusplus_tests
 ✀  
[1;36mstderr:[0m
terminate called after throwing an instance of 'std::runtime_error'
  what():  locale::facet::_S_create_c_locale name not valid


[9/9] 🌖 tomlplusplus:tests - de_DE.utf8                   0s
[K9/9 tomlplusplus:tests - de_DE.utf8        [1;31mFAIL          [0m  0.11s   killed by signal 6 SIGABRT
[1;31m>>> [0mASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 MESON_TEST_ITERATION=1 LC_ALL=de_DE.utf8 MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 MALLOC_PERTURB_=42 UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 /build/source/build/tests/tomlplusplus_tests
 ✀  
[1;36mstderr:[0m
terminate called after throwing an instance of 'std::runtime_error'
  what():  locale::facet::_S_create_c_locale name not valid



Summary of Failures:

1/9 tomlplusplus:tests - en_US.utf8 [1;31mFAIL          [0m  0.11s   killed by signal 6 SIGABRT
2/9 tomlplusplus:tests - ja_JP.utf8 [1;31mFAIL          [0m  0.12s   killed by signal 6 SIGABRT
3/9 tomlplusplus:tests - it_IT.utf8 [1;31mFAIL          [0m  0.14s   killed by signal 6 SIGABRT
5/9 tomlplusplus:tests - tr_TR.utf8 [1;31mFAIL          [0m  0.14s   killed by signal 6 SIGABRT
6/9 tomlplusplus:tests - fr_FR.utf8 [1;31mFAIL          [0m  0.11s   killed by signal 6 SIGABRT
7/9 tomlplusplus:tests - fi_FI.utf8 [1;31mFAIL          [0m  0.13s   killed by signal 6 SIGABRT
8/9 tomlplusplus:tests - zh_CN.utf8 [1;31mFAIL          [0m  0.12s   killed by signal 6 SIGABRT
9/9 tomlplusplus:tests - de_DE.utf8 [1;31mFAIL          [0m  0.11s   killed by signal 6 SIGABRT

Ok:                1   
Fail:              8
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.8, NixOS, 26.11 (Zokor), 26.11.20260822.2c423e0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.96.0-dev-pre20260821-dev_049cc4e
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: signed-caches, gc
System configuration file: /etc/nix/nix.conf
User configuration files: /home/zitrone/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/zitrone/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/zitrone/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/zitrone/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/zitrone/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/1wg9rj5dhjvrzsm8jx089wqzyfbalj37-lix-2.96.0-dev-pre20260821-dev_049cc4e/share`
 - nixpkgs: `/nix/store/yybhs1ybhvk6w56gjywq2x9ipdpx6dd9-source`

### Notify maintainers

@Scrumplex 

probably just needs a `meta.broken = stdenv.hostPlatform.isStatic`

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/556703
