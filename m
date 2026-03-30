From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?NixOS_26.05_=E2=80=93_Feature_Freeze_&_Release_Blockers?=
Date: Mon, 30 Mar 2026 09:04:44 +0000
Message-ID: <504935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504935
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, we are @yayayayaka and @jopejoe1, the release managers for NixOS 26.05 ("Yarara").

We are happy to announce the kickoff of the release schedule! So, it is time to discuss the feature freeze. We want to ensure that this release is as stable and reliable as possible and your contributions are crucial to achieving that goal. Here are the two upcoming dates in that context:

* **2026-04-13** Restrict breaking changes to [Release Critical Packages](https://nixos.github.io/release-wiki/Release-Critical-Packages.html)
* **2026-04-27** Restrict all breaking changes

The first restriction will be in place quite soon, therefore, we encourage all teams to check in now and mention possible blockers, so we get a good overview of what's ahead.

Whether you were pinged or not, we encourage everyone to create issues for release blockers and add them to the [26.05 Blockers project](https://github.com/orgs/NixOS/projects/110).

## Check-in

Please comment your status quo and possible issues as soon as possible. We'll check teams once they have checked in.

If you think some subsystem, person or team should be added or removed from this list, update `maintainers/team-list.nix` in time before the next feature freeze announcement.

## Core

- [x] Module system: @infinisil @roberth
- [ ] stdenv: @NixOS/stdenv
- [x] systemd: @NixOS/systemd
- [x] NixOS tests: @tfc

## Compilers, build systems

- [x] Android: @NixOS/android @johnrtitor
- [x] Bazel: @mboes @avdv @olebedev @groodt @aherrmann @ylecornec @boltzmannrain
- [x] LLVM: @NixOS/llvm
- [x] loongarch64: @NixOS/loongarch64

## Desktop Environments

- [x] Cinnamon: @bobby285271 @mkg20001
- [x] COSMIC: @NixOS/cosmic
- [x] Enlightenment: @NixOS/enlightenment
- [x] GNOME: @NixOS/gnome
- [x] hyprland: @NixOS/hyprland @johnrtitor
- [x] Lomiri: @OPNA2608
- [x] Lumina: @NixOS/lumina
- [x] LXQt: @NixOS/lxqt
- [x] MATE: @bobby285271 @romildo
- [x] Pantheon: @NixOS/pantheon
- [x] Qt-KDE: @NixOS/qt-kde
- [x] Xfce: @bobby285271 @romildo @muscaln

## Languages Ecosystem

- [x] Beam: @NixOS/beam
- [x] C: @Mic92
- [x] Coq: @CohenCyril @Zimmi48 @siraben @vbgl @Alizter @stepbrobd
- [x] CUDA: @NixOS/cuda-maintainers
- [x] Dhall: @Gabriella439
- [ ] golang: @NixOS/golang
- [x] Haskell: @NixOS/haskell
- [ ] Java: @NixOS/java
- [x] lisp: @NixOS/lisp
- [x] lua: @NixOS/lua
- [x] nim: @NixOS/nim
- [ ] Node.js: @winterqt
- [x] OCaml: @NixOS/ocaml
- [x] Perl: @stigtsp @marcusramberg
- [x] php: @NixOS/php
- [ ] Python: @mweinelt @natsukium
- [x] R: @b-rodrigues @bcdarwin @jamespeapen @jbedo @Kupac
- [ ] rust: @NixOS/rust
- [x] SDL: @NixOS/sdl @EvysGarden
- [x] Zig: @RossComputerGuy

## Lix & Nix packaging

- [x] Lix maintainers: @NixOS/lix-maintainers
- [x] Nix packaging: @Artturin @Ericson2314 @lovesegfault @Mic92 @philiptaron @roberth @tomberek @xokdvium
- [x] nixos-rebuild: @thiagokokada

## Platforms

- [x] darwin-core: @NixOS/darwin-core

## Programs

- [x] ACME: @aanderse @arianvp @emilazy @m1cr0man
- [x] electron: @TomaSajt @yayayayaka @teutat3s
- [x] Geospatial: @NixOS/geospatial
- [x] Nextcloud: @bachp @britter @dotlambda @Ma27 @provokateurin
- [x] postgres: @NixOS/postgres
- [x] Xen Project: @NixOS/xen-project

## Everyone else:

- [x] Documentation Team: @NixOS/documentation-team
- [x] Marketing Team: @NixOS/marketing-team
- @NixOS/nixpkgs-committers, @NixOS/nixos-release-managers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/504935
