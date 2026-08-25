From: "raj-magesh" <raj-magesh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mhabit: crash with `no libicui18n.so found`
Date: Tue, 25 Aug 2026 00:45:44 +0000
Message-ID: <556264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/556264
X-GitHub-Login: raj-magesh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Opening the Table Habit application fails with only a black window displayed. On the terminal I ran `mhabit` from, I get the error message shown under logs.

### Steps to reproduce

1. Add `mhabit` to `environment.systemPackages`.
2. Run `mhabit` from the terminal.
3. Look at the terminal output.

### Expected behaviour

`mhabit` opens and runs properly without showing a blank screen.

### Screenshots

_No response_

### Relevant log output
```console
(mhabit:229078): Atk-CRITICAL **: 20:38:00.994: atk_socket_embed: assertion 'plug_id != NULL' failed
Gdk-Message: 20:38:01.022: Unable to load  from the cursor theme
┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
│ Bad state: LinuxCollationLoader: no libicui18n.so found on the system
├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
│ #0   *** *** *** *** *** *** *** *** *** *** *** *** *** *** *** ***
│ #1   pid: 229078, tid: 126301430692736, name io.flutter.ui
│ #2   os: linux arch: x64 comp: no sim: no
│ #3   build_id: '78b6a5ce9b51e6ba6003466c9750e892'
│ #4   isolate_dso_base: 72deb1bfb000, vm_dso_base: 72deb1bfb000
│ #5   isolate_instructions: 72deb21a5e80, vm_instructions: 72deb219f000
│ #6       abs 000072deb29acb9e virt 0000000000db1b9e _kDartIsolateSnapshotInstructions+0x806d1e
│ #7   <asynchronous suspension>
│ #8       abs 000072deb29ac956 virt 0000000000db1956 _kDartIsolateSnapshotInstructions+0x806ad6
│ #9   <asynchronous suspension>
│ #10       abs 000072deb29ac7e2 virt 0000000000db17e2 _kDartIsolateSnapshotInstructions+0x806962
│ #11   <asynchronous suspension>
│ #12       abs 000072deb29ac680 virt 0000000000db1680 _kDartIsolateSnapshotInstructions+0x806800
│ #13   <asynchronous suspension>
├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
│ 2026-08-24 20:38:01.171
├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
│ [app:debugger:main] [FATAL] - 2026-08-24 20:38:01.171 - ------- Catched UN-HANDLED Exception -------
└───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
│ Bad state: LinuxCollationLoader: no libicui18n.so found on the system
├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
│ #0   *** *** *** *** *** *** *** *** *** *** *** *** *** *** *** ***
│ #1   pid: 229078, tid: 126301430692736, name io.flutter.ui
│ #2   os: linux arch: x64 comp: no sim: no
│ #3   build_id: '78b6a5ce9b51e6ba6003466c9750e892'
│ #4   isolate_dso_base: 72deb1bfb000, vm_dso_base: 72deb1bfb000
│ #5   isolate_instructions: 72deb21a5e80, vm_instructions: 72deb219f000
│ #6       abs 000072deb29acb9e virt 0000000000db1b9e _kDartIsolateSnapshotInstructions+0x806d1e
│ #7   <asynchronous suspension>
│ #8       abs 000072deb29ac956 virt 0000000000db1956 _kDartIsolateSnapshotInstructions+0x806ad6
│ #9   <asynchronous suspension>
│ #10       abs 000072deb29ac7e2 virt 0000000000db17e2 _kDartIsolateSnapshotInstructions+0x806962
│ #11   <asynchronous suspension>
│ #12       abs 000072deb29ac680 virt 0000000000db1680 _kDartIsolateSnapshotInstructions+0x806800
│ #13   <asynchronous suspension>
├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
│ 2026-08-24 20:38:01.171
├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
│ [app:debugger:main] [FATAL] - 2026-08-24 20:38:01.171 - ------- Catched UN-HANDLED Exception -------
└───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
```
### Additional context

_No response_

### System metadata

fetching path input 'path:/nix/store/z4wkdlk69gck09s64a8ghpn6h7bxhkyy-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.8, NixOS, 26.11 (Zokor), 26.11.20260823.56c02bc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/raj/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/raj/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/raj/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/raj/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/vnafrww9nnqb9y6p9m1nq5nmbafwm7db-lix-2.95.2/share`
 - nixpkgs: `/nix/store/z4wkdlk69gck09s64a8ghpn6h7bxhkyy-source`

### Notify maintainers

@yzhou216

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/556264
