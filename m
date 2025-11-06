From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ente-auth: broken?
Date: Thu, 06 Nov 2025 08:34:56 +0000
Message-ID: <459076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459076
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Black screen at app startup

### Steps to reproduce

- 1. `nix-shell -p ente-auth`
- 2. run it

### Expected behaviour

The app should start properly

### Screenshots

https://github.com/user-attachments/assets/034c8cd1-bd65-4817-89c2-0c65cf608f46

### Relevant log output
```console
(io.ente.auth:63103): Atk-CRITICAL **: 09:31:45.249: atk_socket_embed: assertion 'plug_id != NULL' failed
flutter:  [ente_logging] [INFO] [2025-11-06 09:31:45.264890] log file for today: File: '/home/sigmanificient/.local/share/io.ente.auth/logs/2025-11-6.txt' with prefix 
flutter: [ente_logging] [INFO] [2025-11-06 09:31:45.264890] app version: '4.4.4+448'
flutter: [ente_logging] [INFO] [2025-11-06 09:31:45.264890] 
flutter:  [main] [INFO] [2025-11-06 09:31:45.264950] Starting app in foreground
flutter:  [Configuration] [INFO] [2025-11-06 09:31:45.265034] Skipping temp folder clear

** (io.ente.auth:63103): WARNING **: 09:31:45.268: libsecret_error: Failed to unlock the keyring
[ERROR:flutter/runtime/dart_vm_initializer.cc(41)] Unhandled Exception: PlatformException(Libsecret error, Failed to unlock the keyring, null, null)
*** *** *** *** *** *** *** *** *** *** *** *** *** *** *** ***
pid: 63103, tid: 139757500446400, name io.flutter.ui
os: linux arch: x64 comp: no sim: no
build_id: '7d7673e2aea280ec350d63b39c53d62a'
isolate_dso_base: 7f1ba555b000, vm_dso_base: 7f1ba555b000
isolate_instructions: 7f1ba59a5e40, vm_instructions: 7f1ba599f000
    #00 abs 00007f1ba5ef9fac virt 000000000099efac _kDartIsolateSnapshotInstructions+0x55416c
    #01 abs 00007f1ba5fd6d89 virt 0000000000a7bd89 _kDartIsolateSnapshotInstructions+0x630f49
<asynchronous suspension>
    #02 abs 00007f1ba5f6276f virt 0000000000a0776f _kDartIsolateSnapshotInstructions+0x5bc92f
<asynchronous suspension>


** (io.ente.auth:63103): WARNING **: 09:31:45.270: libsecret_error: Failed to unlock the keyring
[ERROR:flutter/runtime/dart_vm_initializer.cc(41)] Unhandled Exception: PlatformException(Libsecret error, Failed to unlock the keyring, null, null)
*** *** *** *** *** *** *** *** *** *** *** *** *** *** *** ***
pid: 63103, tid: 139757500446400, name io.flutter.ui
os: linux arch: x64 comp: no sim: no
build_id: '7d7673e2aea280ec350d63b39c53d62a'
isolate_dso_base: 7f1ba555b000, vm_dso_base: 7f1ba555b000
isolate_instructions: 7f1ba59a5e40, vm_instructions: 7f1ba599f000
    #00 abs 00007f1ba5ef9fac virt 000000000099efac _kDartIsolateSnapshotInstructions+0x55416c
    #01 abs 00007f1ba5fd6d89 virt 0000000000a7bd89 _kDartIsolateSnapshotInstructions+0x630f49
<asynchronous suspension>
    #02 abs 00007f1ba5f6276f virt 0000000000a0776f _kDartIsolateSnapshotInstructions+0x5bc92f
<asynchronous suspension>


** (io.ente.auth:63103): WARNING **: 09:31:45.272: libsecret_error: Failed to unlock the keyring
[ERROR:flutter/runtime/dart_vm_initializer.cc(41)] Unhandled Exception: PlatformException(Libsecret error, Failed to unlock the keyring, null, null)
*** *** *** *** *** *** *** *** *** *** *** *** *** *** *** ***
pid: 63103, tid: 139757500446400, name io.flutter.ui
os: linux arch: x64 comp: no sim: no
build_id: '7d7673e2aea280ec350d63b39c53d62a'
isolate_dso_base: 7f1ba555b000, vm_dso_base: 7f1ba555b000
isolate_instructions: 7f1ba59a5e40, vm_instructions: 7f1ba599f000
    #00 abs 00007f1ba5ef9fac virt 000000000099efac _kDartIsolateSnapshotInstructions+0x55416c
    #01 abs 00007f1ba5fd6d89 virt 0000000000a7bd89 _kDartIsolateSnapshotInstructions+0x630f49
<asynchronous suspension>
    #02 abs 00007f1ba5f6276f virt 0000000000a0776f _kDartIsolateSnapshotInstructions+0x5bc92f
<asynchronous suspension>


** (io.ente.auth:63103): WARNING **: 09:31:45.274: libsecret_error: Failed to unlock the keyring
flutter:  [main] [SEVERE] [2025-11-06 09:31:45.274886] Failed to init
flutter: ⤷ type: PlatformException
flutter: ⤷ error: PlatformException(Libsecret error, Failed to unlock the keyring, null, null)
flutter: ⤷ trace: *** *** *** *** *** *** *** *** *** *** *** *** *** *** *** ***
flutter: pid: 63103, tid: 139757500446400, name io.flutter.ui
flutter: os: linux arch: x64 comp: no sim: no
flutter: build_id: '7d7673e2aea280ec350d63b39c53d62a'
flutter: isolate_dso_base: 7f1ba555b000, vm_dso_base: 7f1ba555b000
flutter: isolate_instructions: 7f1ba59a5e40, vm_instructions: 7f1ba599f000
flutter:     #00 abs 00007f1ba5ef9fac virt 000000000099efac _kDartIsolateSnapshotInstructions+0x55416c
flutter:     #01 abs 00007f1ba5fd6d89 virt 0000000000a7bd89 _kDartIsolateSnapshotInstructions+0x630f49
flutter: <asynchronous suspension>
flutter:     #02 abs 00007f1ba5ff4096 virt 0000000000a99096 _kDartIsolateSnapshotInstructi
flutter: ons+0x64e256
flutter: <asynchronous suspension>
flutter:     #03 abs 00007f1ba5ff4021 virt 0000000000a99021 _kDartIsolateSnapshotInstructions+0x64e1e1
flutter: <asynchronous suspension>
flutter:     #04 abs 00007f1ba5ff260a virt 0000000000a9760a _kDartIsolateSnapshotInstructions+0x64c7ca
flutter: <asynchronous suspension>
flutter:     #05 abs 00007f1ba5ff22ad virt 0000000000a972ad _kDartIsolateSnapshotInstructions+0x64c46d
flutter: <asynchronous suspension>
flutter:     #06 abs 00007f1ba5feede2 virt 0000000000a93de2 _kDartIsolateSnapshotInstructions+0x648fa2
flutter: <asynchronous suspension>
flutter:     #07 abs 00007f1ba5feeacf virt 0000000000a93acf _kDartIsolateSnapshotInstructions+0x648c8f
flutter: <asynchronous suspension>
flutter:     #08 abs 00007f1ba5fee9c4 virt 0000000000a939c4 _kDartIsolateSnapshotInstructions+0x648b84
flutter: <asynchronous suspension>
flutter:     #09 abs 00007f1ba5fee910 virt 0000000
flutter: 000a93910 _kDartIsolateSnapshotInstructions+0x648ad0
flutter: <asynchronous suspension>
flutter: 
[ERROR:flutter/runtime/dart_vm_initializer.cc(41)] Unhandled Exception: PlatformException(Libsecret error, Failed to unlock the keyring, null, null)
*** *** *** *** *** *** *** *** *** *** *** *** *** *** *** ***
pid: 63103, tid: 139757500446400, name io.flutter.ui
os: linux arch: x64 comp: no sim: no
build_id: '7d7673e2aea280ec350d63b39c53d62a'
isolate_dso_base: 7f1ba555b000, vm_dso_base: 7f1ba555b000
isolate_instructions: 7f1ba59a5e40, vm_instructions: 7f1ba599f000
    #00 abs 00007f1ba5ef9fac virt 000000000099efac _kDartIsolateSnapshotInstructions+0x55416c
    #01 abs 00007f1ba5fd6d89 virt 0000000000a7bd89 _kDartIsolateSnapshotInstructions+0x630f49
<asynchronous suspension>
    #02 abs 00007f1ba5ff4096 virt 0000000000a99096 _kDartIsolateSnapshotInstructions+0x64e256
<asynchronous suspension>
    #03 abs 00007f1ba5ff4021 virt 0000000000a99021 _kDartIsolateSnapshotInstructions+0x64e1e1
<asynchronous suspension>
    #04 abs 00007f1ba5ff260a virt 0000000000a9760a _kDartIsolateSnapshotInstructions+0x64c7ca
<asynchronous suspension>
    #05 abs 00007f1ba5ff22ad virt 0000000000a972ad _kDartIsolateSnapshotInstructions+0x64c46d
<asynchronous suspension>
    #06 abs 00007f1ba5feede2 virt 0000000000a93de2 _kDartIsolateSnapshotInstructions+0x648fa2
<asynchronous suspension>
    #07 abs 00007f1ba5feeacf virt 0000000000a93acf _kDartIsolateSnapshotInstructions+0x648c8f
<asynchronous suspension>
    #08 abs 00007f1ba5fee9c4 virt 0000000000a939c4 _kDartIsolateSnapshotInstructions+0x648b84
<asynchronous suspension>
    #09 abs 00007f1ba5fee910 virt 0000000000a93910 _kDartIsolateSnapshotInstructions+0x648ad0
<asynchronous suspension>
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.4, NixOS, 25.11 (Xantusia), 25.11.20250902.d0fc308`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/8vfhnwmmzqqzy97q9c5m4bzyaqqf63zy-source`

### Notify maintainers

@niklaskorz
@schnow265
@zi3m5f
@gepbird

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/459076
