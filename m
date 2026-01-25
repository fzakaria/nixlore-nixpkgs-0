From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notion: fix build with GCC 15
Date: Sun, 25 Jan 2026 00:00:43 +0000
Message-ID: <481806.c3795718192@nixpkgs.nixlore.dev>
In-Reply-To: <481806@nixpkgs.nixlore.dev>
References: <481806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481806#issuecomment-3795718192
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 481806`
Commit: [`211d07047f1ec429e0ee8e0cd7d2ddf1403b1d33`](https://github.com/NixOS/nixpkgs/commit/211d07047f1ec429e0ee8e0cd7d2ddf1403b1d33) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/211d07047f1ec429e0ee8e0cd7d2ddf1403b1d33..pull/481806/head))
Merge: [`c56ce53ac295367d00a45413bb4e51229ea91c2b`](https://github.com/NixOS/nixpkgs/commit/c56ce53ac295367d00a45413bb4e51229ea91c2b)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21323691038

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-481806-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/7p4g7y2mdy0fhhwx87r0qzs37lvs8ni6-notion-4.0.4 \
  /nix/store/9mq23d2fgn5jan0yzq9qdw4a82xhdnw7-notion-4.0.4-man
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-481806-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/55yccylq2vpv4b3jmp1gv5zwirqy0yx6-notion-4.0.4 \
  /nix/store/kyqvr4lp039nrckz83f34shdxivh7zhc-notion-4.0.4-man
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- notion
- notion.man

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- notion
- notion.man
