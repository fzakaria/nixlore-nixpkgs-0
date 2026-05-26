From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] scid-vs-pc: fix build with Tcl stubs default
Date: Tue, 26 May 2026 20:11:32 +0000
Message-ID: <524572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524572
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

- Opt `scid-vs-pc` out of the default Tcl configure flags because its non-TEA configure script rejects `--enable-stubs`.
- Preserve the Tcl include/library and exec-prefix flags that the package accepts.

## Tested

- `nix build --no-link --print-out-paths github:johnrichardrinehart/nixpkgs/fix-scid-vs-pc-tcl-stubs#scid-vs-pc`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/524572
base-commit: 002fe0d6bf6f129d98de8bad746bf0a324171a59
