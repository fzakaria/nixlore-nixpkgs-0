From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] zotero-beta: 7.0.0-beta.111+b4f6c050e -> 8.0-beta.20+1233fd5a7
Date: Fri, 19 Dec 2025 09:21:29 +0000
Message-ID: <472322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472322
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

inspired by https://github.com/NixOS/nixpkgs/pull/409474
build/tested on aarch64-linux platform

i tried to replace glxtest/v4l2test/vaapitest with the provided one from firefox-esr, however glxtest form firefox-esr does not work, maybe we should also patchelf --add-needed libGL.so.1 --add-needed libEGL.so.1 for glxtest in firefox-esr

cc @mweinelt maybe a bug in ${firefox-esr}/lib/firefox/glxtest
```
$ ${firefox}/lib/firefox/glxtest 
WARNING
libpci missing
WARNING
libEGL missing
ERROR
libGL.so.1 missing  
$ ${zotero-beta}/usr/lib/zotero-bin-8.0-beta.20+1233fd5a7/glxtest 
DRI_DRIVER
panthor
VENDOR
Mesa
RENDERER
Mali-G610 (Panfrost)
VERSION
OpenGL ES 3.1 Mesa 25.3.1
TFP
TRUE
DRM_RENDERDEVICE
/dev/dri/renderD128
MESA_VENDOR_ID
0x7c90
MESA_DEVICE_ID
0xc99b
TEST_TYPE
EGL
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/472322
base-commit: 704c236d0a9a838d90c963adf1e9ee61652ae82f
