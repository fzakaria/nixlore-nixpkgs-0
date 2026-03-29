From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jogl: remove not required xcbuild
Date: Sun, 29 Mar 2026 23:41:23 +0000
Message-ID: <502982.c4151326487@nixpkgs.nixlore.dev>
In-Reply-To: <502982@nixpkgs.nixlore.dev>
References: <502982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502982#issuecomment-4151326487
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502982`
Commit: [`d5bc0894fc273b38ab074459645f2743823e98c9`](https://github.com/NixOS/nixpkgs/commit/d5bc0894fc273b38ab074459645f2743823e98c9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d5bc0894fc273b38ab074459645f2743823e98c9..pull/502982/head))
Merge: [`41ec22326f935ec7ae8aa124023c11c71710f91f`](https://github.com/NixOS/nixpkgs/commit/41ec22326f935ec7ae8aa124023c11c71710f91f)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23721044756

Download packages from cache:

- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-502982-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/7lia1g559f2a363hygc9y44a10i4ka7y-gephi-0.10.1 \
  /nix/store/cbi7kymzzjiipx1bvf1qvgln12fqyyvd-jogl-2.4.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-502982-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/hw2n3y6spg1zlg7l4krwmihhvf7dzqgc-gephi-0.10.1 \
  /nix/store/l20ia2h4nffj24n5ab3jyndlr2qdpj9v-jogl-2.4.0
```
---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- gephi
- jogl

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- gephi
- jogl
