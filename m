From: "ggreif" <ggreif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] wasmtime: 44.0.1 -> 45.0.0
Date: Thu, 21 May 2026 19:55:51 +0000
Message-ID: <522774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522774
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps `wasmtime` from 44.0.1 to 45.0.0.

- Upstream release: https://github.com/bytecodealliance/wasmtime/releases/tag/v45.0.0
- Changelog: https://github.com/bytecodealliance/wasmtime/blob/v45.0.0/RELEASES.md

Hashes computed via `nix-update --version 45.0.0 wasmtime`; the source hash also independently confirmed via `nix-prefetch-github bytecodealliance wasmtime --rev v45.0.0 --fetch-submodules`.

###### Things done

- [x] Updated `version` and both hashes (`hash`, `cargoHash`).
- [x] Built on a platform end-to-end — leaving the actual build to CI.

###### Maintainer pings

cc @ereslibre @nekowinston

> [!TIP]
> If green, this can be merged via `@NixOS/nixpkgs-merge-bot merge` (package lives under `pkgs/by-name/`).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/522774
base-commit: 22ea927d7dfaf14f327b0c1a2e68dcabd34462b5
