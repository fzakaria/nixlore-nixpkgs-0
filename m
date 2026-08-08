From: "crmne" <crmne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hyprmoncfg: 1.9.0 -> 1.9.1
Date: Sat, 08 Aug 2026 17:58:33 +0000
Message-ID: <550542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550542
X-GitHub-Login: crmne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Updates hyprmoncfg to 1.9.1, a safety patch that protects user-managed monitor configuration files and reliably rolls back unconfirmed previews.

- Built on platform(s): x86_64-linux
- Tested the 1.9.1 source and unchanged vendor hashes with `nix build` in `nixos/nix:latest` through the upstream packaging flake
- Checked the Nix expression as part of the packaging validation suite
- Upstream `go test ./...` passes

No NixOS module changes.

https://github.com/crmne/hyprmoncfg/releases/tag/v1.9.1

---
GitHub: https://github.com/NixOS/nixpkgs/pull/550542
base-commit: 17787f65e29134ffebbd8eaa822eae22276aba19
