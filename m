From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jadx: 1.5.3 -> 1.5.5
Date: Sat, 04 Apr 2026 03:17:32 +0000
Message-ID: <499518.c4186157323@nixpkgs.nixlore.dev>
In-Reply-To: <499518@nixpkgs.nixlore.dev>
References: <499518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499518#issuecomment-4186157323
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 499518`
Commit: [`7da33373e247643d0f55574c914d442850481030`](https://github.com/NixOS/nixpkgs/commit/7da33373e247643d0f55574c914d442850481030) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7da33373e247643d0f55574c914d442850481030..pull/499518/head))
Merge: [`f319234c13552eeb7fba22780a7d9f350f13d7d3`](https://github.com/NixOS/nixpkgs/commit/f319234c13552eeb7fba22780a7d9f350f13d7d3)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23970014627

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-499518-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/2hm56f3czg3nq26j7fx68sbj72297i34-apkleaks-2.6.3 \
  /nix/store/ca8a1xg2dkpcs4sybyvgw4ncwijvicw4-apkleaks-2.6.3-dist \
  /nix/store/9hj1g5b16jhdmm9pmkbgk7ca5cwlwn7f-jadx-1.5.5
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-499518-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/xk1xhw1b4b34lh7hc5rskhgy3pzj65kh-apkleaks-2.6.3 \
  /nix/store/bf1qhiwkyvspify34wd8fjis8fa1daj1-apkleaks-2.6.3-dist \
  /nix/store/khvwx5g4w5q7ch964yaq7cpchl93kkk6-jadx-1.5.5
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-499518-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/6ghl9crci1br9d093pi8rjbhvxx16byy-apkleaks-2.6.3 \
  /nix/store/50mhvbjrcznmjwgn99j7dycpx2ygnmbn-apkleaks-2.6.3-dist \
  /nix/store/4b7nyx3vzfsjnchbrjfb3rfmlsdjfgcm-jadx-1.5.5
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- apkleaks
- apkleaks.dist
- jadx

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- apkleaks
- apkleaks.dist
- jadx

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 3 packages built:

- apkleaks
- apkleaks.dist
- jadx
