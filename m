From: "LeviLovie" <LeviLovie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] arris: init at 2.002
Date: Sat, 28 Nov 2026 13:54:56 +0000
Message-ID: <594577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594577
X-GitHub-Login: LeviLovie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added the [Arris font](https://github.com/huntrontrakkr/arris-type) developed by [Wade Hunter](https://github.com/huntrontrakkr).

## Things done

Added a `package.nix` for the font in `pkgs/by-name/ar/arris/`.

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested:
  - [x] Built `arris` and `arris.webfont`.
  - [x] Formatted with `nixfmt`.
  - [x] Ran `nixpkgs-hammering` (`no-build-output` notice only).
  - [ ] Ran `nixpkgs-review` on this PR.
  
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/594577
base-commit: b7ff91e6a4abdbff434fc263b02cd4ff15e7b676
