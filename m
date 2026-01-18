From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.netbox-routing: 0.3.1 -> 0.3.2
Date: Sun, 18 Jan 2026 17:35:03 +0000
Message-ID: <479028.c3765529205@nixpkgs.nixlore.dev>
In-Reply-To: <479028@nixpkgs.nixlore.dev>
References: <479028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479028#issuecomment-3765529205
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 479028`
Commit: [`e73bed973b4da0f244f1b886ab7c380c1c3ea39a`](https://github.com/NixOS/nixpkgs/commit/e73bed973b4da0f244f1b886ab7c380c1c3ea39a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e73bed973b4da0f244f1b886ab7c380c1c3ea39a..pull/479028/head))
Merge: [`bb78ef1628f3dda7a23ea664d19e6a76ca9ac988`](https://github.com/NixOS/nixpkgs/commit/bb78ef1628f3dda7a23ea664d19e6a76ca9ac988)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21115622167

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-479028-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/pdzdsaah4527zdkrb734pd9ac5bv531r-python3.13-netbox-routing-0.3.2 \
  /nix/store/7fvffayb8rrf6sq9wvng9q7kx4izhqml-python3.13-netbox-routing-0.3.2-dist \
  /nix/store/j8p5islbzbhcmspkrfxs4kcy3n8w1m6v-python3.14-netbox-routing-0.3.2 \
  /nix/store/50gic5ji9y60mvw8rvi98n1zfy0vgici-python3.14-netbox-routing-0.3.2-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-479028-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/rbz7bq6rq4q2hpslvh7lzxym08kgsm2g-python3.13-netbox-routing-0.3.2 \
  /nix/store/6qri10sjff6lrxzxsdhhrxd7a804q8pv-python3.13-netbox-routing-0.3.2-dist \
  /nix/store/g9fpgsls3i8m7qdkzqqrdsgf03gsp625-python3.14-netbox-routing-0.3.2 \
  /nix/store/6hbscc5r1xddnnwikzp52ni5cz2bqj07-python3.14-netbox-routing-0.3.2-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-479028-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/kd1jypzg3ng82pz6ka3w259wxkmw7kkz-python3.13-netbox-routing-0.3.2 \
  /nix/store/djk4l2zyf6v4gkhpc7bxaspp7ik77y36-python3.13-netbox-routing-0.3.2-dist \
  /nix/store/n64465bn8bkyj49f2rm1w942pklxqxg4-python3.14-netbox-routing-0.3.2 \
  /nix/store/ms2cwbggci1ql1iwdpfrimflpjs21ckr-python3.14-netbox-routing-0.3.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-479028-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/lnvrfd05ipbyzr8zvc9f390r74ikiw78-python3.13-netbox-routing-0.3.2 \
  /nix/store/w63xzh2payngrknxlff24cf8hrssy0jx-python3.13-netbox-routing-0.3.2-dist \
  /nix/store/afa14hw8sflzmcd9zmskmp3d6q0yxhf2-python3.14-netbox-routing-0.3.2 \
  /nix/store/81silk2gjsxlgwafplcbdqcc7kfrwmz7-python3.14-netbox-routing-0.3.2-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.netbox-routing
- python313Packages.netbox-routing.dist
- python314Packages.netbox-routing
- python314Packages.netbox-routing.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.netbox-routing
- python313Packages.netbox-routing.dist
- python314Packages.netbox-routing
- python314Packages.netbox-routing.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.netbox-routing
- python313Packages.netbox-routing.dist
- python314Packages.netbox-routing
- python314Packages.netbox-routing.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.netbox-routing
- python313Packages.netbox-routing.dist
- python314Packages.netbox-routing
- python314Packages.netbox-routing.dist
