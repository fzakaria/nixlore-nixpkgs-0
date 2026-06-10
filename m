From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nexusmods-app: remove discontinued package
Date: Wed, 10 Jun 2026 02:23:46 +0000
Message-ID: <530186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530186
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NexusMods.App was [discontinued] by Nexus Mods in January 2026,\* and no longer receives security, compatibility, or feature updates.

_\*although development actually stopped earlier, in late 2025._

In #480338 we marked the package as "insecure". Now that we're in the 26.11 cycle, we should consider removing the package altogether.

I was hoping that we'd see more progress on Vortex's planned Linux support by now, so that we could offer a clear migration path. In lieu of that, I've created an out-of-tree continuation of the `nexusmods-app` package here: https://github.com/MattSturgeon/nma-nix

Hopefully that'll reduce disruption while still keeping Nixpkgs tidy.

@l0b0 let me know if you wish to be a collaborator on that repo.

### Alternatives

- [Amethyst] comprehensive native mod manager, inspired by MO2 (Nixpkgs, Flatpack, AUR)
- [limo] simple native QT mod manager (Nixpkgs, Flatpack, AUR)
- [Vortex]
  - Native Linux (currently unofficial/experimental - [flake](https://github.com/crowquillx/vortex-nix), [Nixpkgs PR](https://github.com/NixOS/nixpkgs/pull/491344))
  - [SteamTinkerLaunch]
  - [NaK] (archived, use older releases for Vortex)
- [Mod Organizer 2]
  - [SteamTinkerLaunch]
  - [NaK] (archived, use newer releases for MO2)
  - [Fluorine Manager] an attempt at porting Mod Organizer 2 to Linux with FUSE

[Amethyst]: https://github.com/ChrisDKN/Amethyst-Mod-Manager
[NexusMods.App]: https://github.com/Nexus-Mods/NexusMods.App
[discontinued]: https://www.nexusmods.com/news/15424
[limo]: https://github.com/limo-app/limo
[Vortex]: https://www.nexusmods.com/vortex
[Mod Organizer 2]: https://github.com/Modorganizer2/modorganizer
[SteamTinkerLaunch]: https://github.com/sonic2kk/steamtinkerlaunch
[NaK]: https://github.com/SulfurNitride/NaK
[Fluorine Manager]: https://github.com/SulfurNitride/Fluorine-Manager

## Things done

- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/530186
base-commit: 33918f7f77e42eb0f562b84d408b2a4e2380fa07
