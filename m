From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?NixOS_26.11_=E2=80=93_Feature_Freeze_&_Release_Blockers?=
Date: Mon, 28 Sep 2026 17:37:06 +0000
Message-ID: <567960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/567960
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Highly, we are @Scrumplex and @yayayayaka, the release managers for NixOS 26.11 ("Zokor").

We are happy to announce the kickoff of the release schedule! So, it is time to discuss the feature freeze. We want to ensure that this release is as stable and reliable as possible and your contributions are crucial to achieving that goal. Here are the two upcoming dates in that context:

* **2026-10-12** Restrict breaking changes to [Release Critical Packages](https://nixos.github.io/release-wiki/Release-Critical-Packages.html)
* **2026-10-26** Restrict all breaking changes

The first restriction will be in place quite soon, therefore, we encourage all teams to check in now and mention possible blockers, so we get a good overview of what's ahead.

Whether you were pinged or not, we encourage everyone to create issues for release blockers and add them to the [26.11 Blockers project](https://github.com/orgs/NixOS/projects/119).

## Check-in

Please comment your status quo and possible issues as soon as possible. We'll check teams once they have checked in.

If you think some subsystem, person or team should be added or removed from this list, update `maintainers/team-list.nix` in time before the next feature freeze announcement.

## Core

- [x] Module system: @infinisil @roberth
- [x] stdenv: @NixOS/stdenv
- [x] systemd: @NixOS/systemd
- [x] NixOS test driver: @NixOS/test-driver

## Compilers, build systems

- [x] Android: @NixOS/android @johnrtitor
- [ ] Bazel: @avdv @groodt @boltzmannrain
- [x] GCC: @vcunat @Ericson2314
- [x] LLVM: @NixOS/llvm
- [x] loongarch64: @NixOS/loongarch64

## Desktop Environments

- [x] Cinnamon: @bobby285271 @mkg20001
- [x] COSMIC: @NixOS/cosmic
- [ ] Enlightenment: @NixOS/enlightenment
- [x] GNOME: @NixOS/gnome
- [x] hyprland: @NixOS/hyprland @johnrtitor
- [ ] Lomiri: @OPNA2608
- [ ] Lumina: @NixOS/lumina
- [x] LXQt: @NixOS/lxqt
- [x] MATE: @bobby285271 @romildo
- [x] Pantheon: @NixOS/pantheon
- [x] Qt-KDE: @NixOS/qt-kde
- [x] Xfce: @bobby285271 @romildo @muscaln

## Languages Ecosystem

- [x] Beam: @NixOS/beam
- [ ] C: @Mic92
- [x] Coq: @CohenCyril @Zimmi48 @siraben @vbgl @Alizter @stepbrobd
- [x] CUDA: @NixOS/cuda-maintainers 
- [x] Dhall: @Gabriella439
- [x] golang: @NixOS/golang @katexochen
- [x] Haskell: @NixOS/haskell
- [ ] Java: @NixOS/java
- [x] lisp: @NixOS/lisp
- [x] lua: @NixOS/lua
- [x] nim: @NixOS/nim
- [ ] Node.js: @winterqt
- [x] OCaml: @NixOS/ocaml
- [ ] Perl: @stigtsp @marcusramberg
- [x] php: @NixOS/php
- [ ] Python: @mweinelt
- [x] R: @b-rodrigues @bcdarwin @jamespeapen @jbedo @Kupac
- [ ] rust: @NixOS/rust
- [x] SDL: @NixOS/sdl @evysgarden
- [x] Swift: @reckenrode @Samasaur1 @stephank
- [x] Zig: @RossComputerGuy

## Lix & Nix packaging

- [x] Lix maintainers: @NixOS/lix-maintainers
- [x] Nix packaging: @Artturin @Ericson2314 @lovesegfault @Mic92 @philiptaron @roberth @tomberek @xokdvium
- [x] nixos-rebuild: @thiagokokada

## Platforms

- [ ] darwin-core: @NixOS/darwin-core

## Programs

- [ ] ACME: @aanderse @arianvp @emilazy @m1cr0man
- [x] electron: @TomaSajt @yayayayaka @teutat3s
- [x] Geospatial: @NixOS/geospatial
- [x] Nextcloud: @bachp @britter @dotlambda @Ma27 @provokateurin @staticdev
- [x] postgres: @NixOS/postgres
- [x] Xen Project: @NixOS/xen-project

## Everyone else:

- [x] Documentation Team: @NixOS/documentation-team
- [x] Marketing Team: @NixOS/marketing-team
- @NixOS/nixpkgs-committers, @NixOS/nixos-release-managers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/567960
