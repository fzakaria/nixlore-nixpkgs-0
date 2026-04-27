From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gui-for-singbox: 1.21.0 -> 1.23.2, migrate to fetcherVersion = 3
Date: Mon, 27 Apr 2026 15:53:59 +0000
Message-ID: <514083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514083
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream deleted the v1.21.0 tag, leaving the package unbuildable (the source fetch returned 404). Bump to the latest tag `v1.23.2` and migrate `fetchPnpmDeps` from `fetcherVersion = 2` to `fetcherVersion = 3` in the same change. Source, pnpm deps, and Go vendor hashes regenerated.

Builds and runs on x86_64-linux.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/514083
base-commit: df27d2f34c3573c6bf1bff9098c732e08255a4cb
