From: "urs-eller" <urs-eller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] infisical: 0.43.110 -> 0.43.123
Date: Thu, 20 Aug 2026 15:10:48 +0000
Message-ID: <554717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554717
X-GitHub-Login: urs-eller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps the Infisical CLI to the current upstream release.

Changelog: https://github.com/Infisical/cli/releases/tag/v0.43.123

Hashes taken from the release's `checksums.txt` / `checksums-darwin.txt` and cross-checked with `nix-prefetch-url` for all three platforms. Built and ran `infisical --version` on aarch64-darwin.

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- [x] Tested, as applicable: `infisical --version` reports 0.43.123
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

Supersedes #553988 (r-ryantm, 0.43.122): 0.43.123 was released on 2026-08-19. Happy to rebase onto #551194 (move to pkgs/by-name) if that lands first.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/554717
base-commit: 676bb8b57661ab9b36ca576e0910eff919a6a180
