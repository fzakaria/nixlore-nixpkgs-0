From: "llehouerou" <llehouerou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] waves: 0.1.42 -> 0.1.43
Date: Tue, 24 Mar 2026 18:40:06 +0000
Message-ID: <503117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503117
X-GitHub-Login: llehouerou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

waves: 0.1.42 -> 0.1.43

[Changelog](https://github.com/llehouerou/waves/releases/tag/v0.1.43)

Show error messages when f-sequence services aren't configured, fix export selection in library browser mode, and add FreeBSD support for Last.fm scrobbling and MPRIS/notifications.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/503117
base-commit: ce031847d1052b833760206f59d6f9e93b24d3a4
