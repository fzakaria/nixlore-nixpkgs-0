From: "mtul0729" <mtul0729@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] siyuan: add myul as maintainer
Date: Fri, 15 May 2026 03:58:14 +0000
Message-ID: <520307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520307
X-GitHub-Login: mtul0729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

- Added `myul` to `maintainers/maintainer-list.nix`
- Added `myul` to `siyuan.meta.maintainers`

## Testing

- `nix-build lib/tests/maintainers.nix`
- `nix eval --raw .#siyuan.version`
- `nix eval --json .#siyuan.meta.maintainers`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/520307
base-commit: 413a71f5fc000caa725c14842d8338e1c52238e2
