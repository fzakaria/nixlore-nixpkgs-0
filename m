From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] naja: 0.2.13 -> 0.3.0
Date: Wed, 10 Dec 2025 00:31:49 +0000
Message-ID: <469447.c3634855450@nixpkgs.nixlore.dev>
In-Reply-To: <469447@nixpkgs.nixlore.dev>
References: <469447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469447#issuecomment-3634855450
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 469447`
Commit: [`4257a296316ebddd0f235eee2d6b0758cd0dd164`](https://github.com/NixOS/nixpkgs/commit/4257a296316ebddd0f235eee2d6b0758cd0dd164) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4257a296316ebddd0f235eee2d6b0758cd0dd164..pull/469447/head))
Merge: [`0d20abb0ffefe9535f6b50fa8981a49fc3fce618`](https://github.com/NixOS/nixpkgs/commit/0d20abb0ffefe9535f6b50fa8981a49fc3fce618)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20082964673

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-469447-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/f9cw2mlqs9w3scnsv2lqycya3wy5pi7y-naja-0.3.0 \
  /nix/store/lvk4b1a7p96b4kd0a5i3ysch1k12pmcj-naja-0.3.0-dev \
  /nix/store/ai8ab59k71qbzaqxj2mizv6r70zm71n7-naja-0.3.0-lib
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-469447-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/38hmshsxc0xkqpwpyr2dy11kiafxii6m-naja-0.3.0 \
  /nix/store/77fhbcqrf3d6xpibwyma8c22rsn7wjbf-naja-0.3.0-dev \
  /nix/store/99bnrfmvlb03ck7aiqm7ah19pxjxlary-naja-0.3.0-lib
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-469447-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/rpc6pw52r2yw3py9rpv4q5azma4zr37m-naja-0.3.0 \
  /nix/store/9daazb5p8lc4hl8nsm3p5s8mf8djhw8a-naja-0.3.0-dev \
  /nix/store/6pvfv2sn8d3wzrrhjddivqbv7503df3a-naja-0.3.0-lib
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-469447-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/kxrqnm3vlr7vvxphjki4lx6r3z00g0rd-naja-0.3.0 \
  /nix/store/a5mcglh5pfyarp9hizzr29y21rsfdwms-naja-0.3.0-dev \
  /nix/store/pa4b797lp3mzv6br4qifphg6kldw644b-naja-0.3.0-lib
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- naja
- naja.dev
- naja.lib

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- naja
- naja.dev
- naja.lib

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- naja
- naja.dev
- naja.lib

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- naja
- naja.dev
- naja.lib
