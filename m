From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?NixOS_25.11_=E2=80=93_Feature_Freeze_&_Release_Blockers?=
Date: Sat, 20 Sep 2025 18:00:58 +0000
Message-ID: <444721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444721
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, we are @jopejoe1 and @leona-ya, the release managers for NixOS 25.11 ("Xantusia").

It's time for this release's *Feature Freeze & Release Blockers*. To make sure that this is going to be a stable and reliable release, please tell us about any release blockers here and add them to the [25.11 Blockers Project](https://github.com/orgs/NixOS/projects/103).

For context, the feature freezes are going to start on the following 2 dates:

- **~2025-10-04 00:00 UTC~ 2025-10-11 00:00 UTC** Restrict breaking changes to [Release Critical Packages](https://nixos.github.io/release-wiki/Release-Critical-Packages.html)
- **~2025-10-18 00:00 UTC~ 2025-10-25 00:00 UTC** Restrict all breaking changes

So we encourage all teams to check in now and to mention possible blockers, so that we can get an overview of what's ahead of us.

# Check-in
Please comment your status quo and possible issues as soon as possible. We'll check teams once they have checked in.

If you think some subsystem, person or team should be added or removed from this list, update `maintainers/team-list.nix` and your GitHub team members in time before the next feature freeze announcement.

## Core
- [x] Module system: @infinisil @roberth
- [ ] NixOS tests: @tfc
- [x] stdenv: @NixOS/stdenv
- [x] systemd: @NixOS/systemd

## Platforms
- [x] Darwin: @NixOS/darwin-core
- [x] LoongArch64: @NixOS/loongarch64

## Languages Ecosystem
- [x] BEAM: @NixOS/beam @minijackson
- [x] C: @matthewbauer @Mic92
- [ ] Coq: @CohenCyril @Zimmi48 @siraben @vbgl @Alizter @stepbrobd
- [x] Dhall: @Gabriella439
- [ ] Go: @NixOS/golang
- [ ] Haskell: @NixOS/haskell
- [x] Java: @NixOS/java
- [ ] lisp: @NixOS/lisp
- [x] lua: @NixOS/lua
- [ ] Node.js: @winterqt
- [ ] OCaml: @NixOS/ocaml
- [ ] Perl: @stigtsp @marcusramberg @zakame
- [x] PHP: @NixOS/php @piotrkwiecinski
- [x] Python: @mweinelt @natsukium
- [x] R: @b-rodrigues @bcdarwin @jbedo @Kupac
- [ ] Ruby:
- [ ] Rust: @NixOS/rust
- [ ] Zig: @figsoda @RossComputerGuy


## Compilers, build systems
- [x] Android: @NixOS/android @johnrtitor
- [x] Bazel: @mboes @uri-canva @avdv @olebedev @groodt @aherrmann @ylecornec @boltzmannrain
- [ ] LLVM: @NixOS/llvm

## Desktop environments
- [x] Cinnamon: @bobby285271 @mkg20001
- [x] cosmic: @NixOS/cosmic @drakon64
- [x] DDE: @wineee
- [ ] Enlightenment: @NixOS/enlightenment
- [ ] GNOME: @NixOS/gnome @bobby285271 @dasj19
- [x] Hyprland: @NixOS/hyprland @johnrtitor
- [x] Lomiri: @OPNA2608
- [ ] Lumina: @NixOS/lumina
- [ ] LXQt: @NixOS/lxqt
- [x] MATE: @bobby285271 @johannesloetzsch @romildo
- [x] Pantheon: @NixOS/pantheon
- [x] Qt / KDE: @NixOS/qt-kde @ilya-fedin @K900 @LunNova @mjm @NickCao @SuperSandro2000
- [x] Xfce: @bobby285271 @romildo @muscaln

## Programs
- [ ] ACME: @aanderse @arianvp @emilazy @flokli @m1cr0man
- [ ] CloudPosse: @dudymas
- [x] Lix ecosystem: @RaitoBezarius @Qyriad @9999years @lf- @alois31
- [x] Nextcloud: @bachp @britter @dotlambda @Ma27 @provokateurin
- [x] Nix/nix-cli ecosystem: @edolstra @Mic92 @tomberek @roberth @Ericson2314
- [x] nixos-rebuild: @thiagokokada
- [ ] PostgreSQL: @thoughtpolice @Ma27 @wolfgangwalther
- [x] SDL: @NixOS/SDL @EvysGarden
- [x] Xen Project Hypervisor: @NixOS/xen-project

## Others
- [ ] Docs: @NixOS/documentation-team
- [ ] Everyone else: @NixOS/nixpkgs-committers 
- [x] Geospatial: @NixOS/geospatial @autra @sikmir @imincik 
- [ ] Marketing: @tomberek

---
GitHub: https://github.com/NixOS/nixpkgs/issues/444721
