From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n64recomp: 0-unstable-2025-12-11 -> 0-unstable-2025-12-31
Date: Sun, 04 Jan 2026 16:20:31 +0000
Message-ID: <476457.c3708221510@nixpkgs.nixlore.dev>
In-Reply-To: <476457@nixpkgs.nixlore.dev>
References: <476457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476457#issuecomment-3708221510
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 476457`
Commit: [`ff0ad8e0b8429c50b0ea81a7168e2a1446e70f66`](https://github.com/NixOS/nixpkgs/commit/ff0ad8e0b8429c50b0ea81a7168e2a1446e70f66) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ff0ad8e0b8429c50b0ea81a7168e2a1446e70f66..pull/476457/head))
Merge: [`3e9e26b0d0eb7a50b85e7e1adb3a1855967ae936`](https://github.com/NixOS/nixpkgs/commit/3e9e26b0d0eb7a50b85e7e1adb3a1855967ae936)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20695698033

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-476457-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/agdf6clz927lzp4j4nkj411dydhhp3qj-n64recomp-0-unstable-2025-12-31
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-476457-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ghi0hk8k6gjrncl61qyaib17jlp6arf4-n64recomp-0-unstable-2025-12-31
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- mariokart64recomp
- zelda64recomp

  :white_check_mark: 1 package built:

- n64recomp

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- n64recomp
