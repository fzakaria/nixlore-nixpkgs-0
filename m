From: "llehouerou" <llehouerou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] waves: 0.1.41 -> 0.1.42
Date: Thu, 05 Mar 2026 19:21:53 +0000
Message-ID: <496973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496973
X-GitHub-Login: llehouerou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

waves: 0.1.41 -> 0.1.42

[Changelog](https://github.com/llehouerou/waves/releases/tag/v0.1.42)

Fixes MPRIS metadata causing dbus errors on startup for desktop shells that query player properties (e.g. Hyprland + Noctalia Shell).

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested, as applicable:
  - [Built, ran and tested locally](https://nixos.org/manual/nixpkgs/unstable/#sec-building-simple)
- For new packages:
  - [ ] Added to `pkgs/by-name`
- [x] Determined the impact on dependent packages (e.g. by running `nix-build -A nixosTests`)
- [x] Ensured that relevant tests pass with: `nix-build -A tests.waves` or `nix-build -A nixosTests.waves`
- [x] Verified the [code] is in good shape

---
GitHub: https://github.com/NixOS/nixpkgs/pull/496973
base-commit: 917fec990948658ef1ccd07cef2a1ef060786846
