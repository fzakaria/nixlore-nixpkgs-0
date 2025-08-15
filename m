From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: flutterPackages-source.v3_29
Date: Fri, 15 Aug 2025 08:19:01 +0000
Message-ID: <433931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433931
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

build flutterPackages-source.v3_29

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/304177638

### Relevant log output

```console
ERROR: noBrokenSymlinks: the symlink /nix/store/82b0bhzq6xxdppr508wz8hnzmp4jvjqj-flutter-engine-release-cf56914b326edb0ccb123ffdc60f00060bd513fa/out/host_release/gen/dart-pkg/sky_engine/LICENSE points to /build directory: /build/flutter-engine-source-cf56914b326edb0ccb123ffdc60f00060bd513fa-x86_64-linux-x86_64-linux/src/flutter/sky/packages/sky_engine/LICENSE
ERROR: noBrokenSymlinks: the symlink /nix/store/82b0bhzq6xxdppr508wz8hnzmp4jvjqj-flutter-engine-release-cf56914b326edb0ccb123ffdc60f00060bd513fa/out/host_release/gen/dart-pkg/sky_engine/lib/_empty.dart points to /build directory: /build/flutter-engine-source-cf56914b326edb0ccb123ffdc60f00060bd513fa-x86_64-linux-x86_64-linux/src/flutter/sky/packages/sky_engine/lib/_empty.dart
ERROR: noBrokenSymlinks: the symlink /nix/store/82b0bhzq6xxdppr508wz8hnzmp4jvjqj-flutter-engine-release-cf56914b326edb0ccb123ffdc60f00060bd513fa/out/host_release/gen/dart-pkg/sky_engine/sdk_ext/vmservice_io.dart points to /build directory: /build/flutter-engine-source-cf56914b326edb0ccb123ffdc60f00060bd513fa-x86_64-linux-x86_64-linux/src/flutter/third_party/dart/sdk/lib/_internal/vm/bin/vmservice_io.dart
ERROR: noBrokenSymlinks: the symlink /nix/store/82b0bhzq6xxdppr508wz8hnzmp4jvjqj-flutter-engine-release-cf56914b326edb0ccb123ffdc60f00060bd513fa/out/host_release/gen/dart-pkg/sky_engine/sdk_ext/vmservice_server.dart points to /build directory: /build/flutter-engine-source-cf56914b326edb0ccb123ffdc60f00060bd513fa-x86_64-linux-x86_64-linux/src/flutter/third_party/dart/sdk/lib/_internal/vm/bin/vmservice_server.dart
ERROR: noBrokenSymlinks: the symlink /nix/store/82b0bhzq6xxdppr508wz8hnzmp4jvjqj-flutter-engine-release-cf56914b326edb0ccb123ffdc60f00060bd513fa/out/host_release/gen/dart-pkg/sky_engine/README.md points to /build directory: /build/flutter-engine-source-cf56914b326edb0ccb123ffdc60f00060bd513fa-x86_64-linux-x86_64-linux/src/flutter/sky/packages/sky_engine/README.md
ERROR: noBrokenSymlinks: the symlink /nix/store/82b0bhzq6xxdppr508wz8hnzmp4jvjqj-flutter-engine-release-cf56914b326edb0ccb123ffdc60f00060bd513fa/out/host_release/gen/dart-pkg/sky_engine/pubspec.yaml points to /build directory: /build/flutter-engine-source-cf56914b326edb0ccb123ffdc60f00060bd513fa-x86_64-linux-x86_64-linux/src/flutter/sky/packages/sky_engine/pubspec.yaml
ERROR: noBrokenSymlinks: found 6 dangling symlinks, 0 reflexive symlinks and 0 unreadable symlinks
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.42, NixOS, 23.05 (Stoat), 23.05.20230818.abcdef`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixos-23.05"`
 - channels(user): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


### Notify maintainers

@ericdallo @mkg20001 @RossComputerGuy @FlafyDev @hacker1024

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/433931
