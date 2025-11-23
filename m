From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rnp: 0.18.0 -> 0.18.1 (#463801)
Date: Sun, 23 Nov 2025 07:05:30 +0000
Message-ID: <463803.c3567564743@nixpkgs.nixlore.dev>
In-Reply-To: <463803@nixpkgs.nixlore.dev>
References: <463803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463803#issuecomment-3567564743
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 463803`
Commit: [`e91a9d611e442ae0639772357a4dc30518bd70d6`](https://github.com/NixOS/nixpkgs/commit/e91a9d611e442ae0639772357a4dc30518bd70d6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e91a9d611e442ae0639772357a4dc30518bd70d6..pull/463803/head))
Merge: [`8fb217c05939c988976a22915b839dcdda8d7a5b`](https://github.com/NixOS/nixpkgs/commit/8fb217c05939c988976a22915b839dcdda8d7a5b)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19606110517

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-463803-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/j3sdc0s2r4z98bhk44k81482cri7344x-rnp-0.18.1 \
  /nix/store/scrwdz9rzwvy1d07bvfrqbpp6h2773il-rnp-0.18.1-dev \
  /nix/store/dq7bj6q7pa151xia3qxsanhxf5dlxxdx-rnp-0.18.1-lib
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-463803-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/86ypgmr66l1g6j8gv4478mjbli2cwgch-rnp-0.18.1 \
  /nix/store/fsf6w3sqmkw4019gcmm17cxm036p3ibr-rnp-0.18.1-dev \
  /nix/store/lg4wgnw8hr1809lfbrizjxqxshbpnzbh-rnp-0.18.1-lib
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-463803-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/9b1svh58d7pkmvnpqqypfzqnpkmfy2v3-rnp-0.18.1 \
  /nix/store/4z09h3z3j5pqhn27pq1bl2aw8j160kf3-rnp-0.18.1-dev \
  /nix/store/gmd30iwnw1zvn2cw563ycm4drirj73n7-rnp-0.18.1-lib
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-463803-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/kga8d1sj26ml63lqgm414d85qzqcx9cd-rnp-0.18.1 \
  /nix/store/ad99jlqsmvcyxmh7851kv3fn6205zr7m-rnp-0.18.1-dev \
  /nix/store/51k00mf3q9vjw194s260n582cysmim70-rnp-0.18.1-lib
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
