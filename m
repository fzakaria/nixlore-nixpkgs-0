From: "stealthybox" <stealthybox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] [Backport release-26.05] fluxcd: 2.8.8 -> 2.9.4
Date: Wed, 26 Aug 2026 04:05:10 +0000
Message-ID: <556613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556613
X-GitHub-Login: stealthybox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manual backport of the fluxcd 2.9.4 to `release-26.05`

auto-backport failed: https://github.com/NixOS/nixpkgs/pull/552029#issuecomment-5343533101

Cherry-picked from master:

- 3ce0672e05be fluxcd: remove superherointj from maintainers (#532708)
- 627d8c6c4727 fluxcd: 2.8.8 -> 2.9.0 (#537960)
- 9c672d119ddf fluxcd: 2.9.0 -> 2.9.1 (#539442)
- bf13b635d62a fluxcd: 2.9.1 -> 2.9.2 (#542794)
- 5b79c00d1290 fluxcd: 2.9.2 -> 2.9.3 (#545856)
- f7003d522005 fluxcd: 2.9.3 -> 2.9.4 (#552029)

resulting `pkgs/by-name/fl/fluxcd` is identical to master

- built on aarch64-linux
- tested basic functionality of the binary (`flux --version`, `flux check`)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/556613
base-commit: 74351b46498a1a492c7a0df8f83dfad5072dac10
