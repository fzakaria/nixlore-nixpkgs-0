From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] rnp: 0.18.0 -> 0.18.1 (#463801)
Date: Tue, 25 Nov 2025 02:13:40 +0000
Message-ID: <464757.c3573507730@nixpkgs.nixlore.dev>
In-Reply-To: <464757@nixpkgs.nixlore.dev>
References: <464757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464757#issuecomment-3573507730
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 464757`
Commit: [`01e7542e32f92ef45feadafa664251fc4fa3815d`](https://github.com/NixOS/nixpkgs/commit/01e7542e32f92ef45feadafa664251fc4fa3815d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/01e7542e32f92ef45feadafa664251fc4fa3815d..pull/464757/head))
Merge: [`f916014a5f36f7b625761e0dc5dd88011bf4cd17`](https://github.com/NixOS/nixpkgs/commit/f916014a5f36f7b625761e0dc5dd88011bf4cd17)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19655644752

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464757-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/pik4f60qhza56n7gafk8j3c9gsq5jsah-rnp-0.18.1 \
  /nix/store/7nwprmk0l12n6y7pkkhd8hpjpwc89mjn-rnp-0.18.1-dev \
  /nix/store/5y85mgbgkyz2syc9bjqnf06zbjdnxpmi-rnp-0.18.1-lib
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464757-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ml9f2gd9vqd83pjhhz0nxzj7xrr3fk5b-rnp-0.18.1 \
  /nix/store/h50j6fh5ywnd4403dapv9nndzr6ka493-rnp-0.18.1-dev \
  /nix/store/3rszvn05gcfd2q3a50y8qjdbbvhq3dpw-rnp-0.18.1-lib
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-464757-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/7xax7z3q96salsxd27jr48bl78pyd2y6-rnp-0.18.1 \
  /nix/store/i663qz0c5rhfwpkx7hap9kwsmgvgziym-rnp-0.18.1-dev \
  /nix/store/yjdsxy1k2q2j2kqajkr2crvv2iglr46v-rnp-0.18.1-lib
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-464757-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/gz1m2s51i05aki2zpvv81p7bfklln6ai-rnp-0.18.1 \
  /nix/store/va0z3fpk061n4q9p113vvzi9a9jvbk5r-rnp-0.18.1-dev \
  /nix/store/yrmcvqsd5ankd685zk91sm9z1jwqs3fy-rnp-0.18.1-lib
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- rnp
- rnp.dev
- rnp.lib

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- rnp
- rnp.dev
- rnp.lib

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- rnp
- rnp.dev
- rnp.lib

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- rnp
- rnp.dev
- rnp.lib
