From: "crmne" <crmne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hyprmoncfg: 1.8.0 -> 1.9.0
Date: Wed, 05 Aug 2026 16:39:54 +0000
Message-ID: <549587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549587
X-GitHub-Login: crmne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Updates hyprmoncfg to 1.9.0.

- Built on platform(s): x86_64-linux
- Tested the 1.9.0 source and vendor hashes with `nix build` in `nixos/nix:latest` through the upstream packaging flake
- Checked the nixpkgs expression with `nix-instantiate --parse`
- Upstream `go test ./...` passes

No NixOS module changes.

https://github.com/crmne/hyprmoncfg/releases/tag/v1.9.0

---
GitHub: https://github.com/NixOS/nixpkgs/pull/549587
base-commit: 450c653956ced615b353e000e872b8c424ca8f3c
