From: "stealthybox" <stealthybox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] [Backport release-26.05] fluxcd-operator-mcp: 0.50.0 -> 0.58.1
Date: Thu, 27 Aug 2026 19:19:51 +0000
Message-ID: <557135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557135
X-GitHub-Login: stealthybox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manual backport of fluxcd-operator-mcp 0.50.0 -> 0.58.1 to `release-26.05`

auto-backport failed: https://github.com/NixOS/nixpkgs/pull/557006#issuecomment-5443495258
(no backports were tagged on the earlier PRs)

Cherry-picked from master:

- dddb0d1d8917 fluxcd-operator-mcp: 0.50.0 -> 0.52.0 (#532296)
- af24e675e55b treewide: follow some GitHub redirects for `fetchFromGitHub` (#538077)
  — partial pick restricted to `pkgs/by-name/fl/fluxcd-operator-mcp` (repo rename `fluxcd-operator` -> `flux-operator`)
- 8b420c4eadcb fluxcd-operator-mcp: 0.52.0 -> 0.58.0 (#541120)
- 49c7875dacdd fluxcd-operator-mcp: 0.58.0 -> 0.58.1 (#557006)

resulting `pkgs/by-name/fl/fluxcd-operator-mcp` is identical to master

- built on aarch64-linux
- tested basic functionality of the binary (`flux-operator-mcp --version`)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/557135
base-commit: ac350bcb9a159e37229535bce88ffc0f5876fd57
