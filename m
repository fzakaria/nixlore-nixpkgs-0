From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytibber: 0.37.0 -> 0.37.1
Date: Fri, 17 Apr 2026 01:55:33 +0000
Message-ID: <510735.c4264734251@nixpkgs.nixlore.dev>
In-Reply-To: <510735@nixpkgs.nixlore.dev>
References: <510735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510735#issuecomment-4264734251
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 510735`
Commit: [`09ceadef610c7155a99a1f5f1f356fdfc70bedb2`](https://github.com/NixOS/nixpkgs/commit/09ceadef610c7155a99a1f5f1f356fdfc70bedb2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/09ceadef610c7155a99a1f5f1f356fdfc70bedb2..pull/510735/head))
Merge: [`cd6899b934db9c9022ee953f947b0fee3fd4789b`](https://github.com/NixOS/nixpkgs/commit/cd6899b934db9c9022ee953f947b0fee3fd4789b)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24543553077

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-510735-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/sd8chcs3q81hgnxhmq04jl8j34fwfrf5-python3.13-pytibber-0.37.1 \
  /nix/store/5qix5zv4bab81fj1kqzxqs4rxv05795y-python3.13-pytibber-0.37.1-dist \
  /nix/store/88w6mzb4dlasig6v6vrqb6qyr9djg55b-python3.14-pytibber-0.37.1 \
  /nix/store/5bxdl053az5lkzkzmm6vfs2r1aygnrl5-python3.14-pytibber-0.37.1-dist \
  /nix/store/k5zmjv0j2r3hr0j7hy6zaakfhl37w3ck-homeassistant-test-tibber-2026.4.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-510735-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/7vl69rmvylwjwi1a08h3q349x7zr3iy2-python3.13-pytibber-0.37.1 \
  /nix/store/hqqky5bw722nz9vl2aks1ipgrr3bk0bh-python3.13-pytibber-0.37.1-dist \
  /nix/store/mds4ar6z48fm5lyxf2gsk2i432p171h0-python3.14-pytibber-0.37.1 \
  /nix/store/vbhbjgqdxfx0n8qgbzkcq8mp3wkz1a28-python3.14-pytibber-0.37.1-dist \
  /nix/store/gid5xj20ai5m3dgaqaql2268a6dqmxib-homeassistant-test-tibber-2026.4.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-510735-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/kw5dhsb0yznhrxbah43jqd9jf1sfsdyd-python3.13-pytibber-0.37.1 \
  /nix/store/wv5sqzdlmpckk27yhixya2lxclmmvcm1-python3.13-pytibber-0.37.1-dist \
  /nix/store/bqxhw877595dasb5nnxkh64z8dcbj645-python3.14-pytibber-0.37.1 \
  /nix/store/3r9an14k3w04nzay1b5vhcg1l3283k3n-python3.14-pytibber-0.37.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-510735-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ipbgk50mc97m39rcrjmhfa3ba7qmd4c3-python3.13-pytibber-0.37.1 \
  /nix/store/01gw3ps04alh1rlq1j0a7iz7kw1an6sb-python3.13-pytibber-0.37.1-dist \
  /nix/store/7br3x406v5jc9hm29d2pj1cxgklg88wa-python3.14-pytibber-0.37.1 \
  /nix/store/n7rmmdr1ix3jq4f4npxfdybqkqx1cqxl-python3.14-pytibber-0.37.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.pytibber
- python313Packages.pytibber.dist
- python314Packages.pytibber
- python314Packages.pytibber.dist
- tests.home-assistant-components.tibber

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.pytibber
- python313Packages.pytibber.dist
- python314Packages.pytibber
- python314Packages.pytibber.dist
- tests.home-assistant-components.tibber

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.pytibber
- python313Packages.pytibber.dist
- python314Packages.pytibber
- python314Packages.pytibber.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.pytibber
- python313Packages.pytibber.dist
- python314Packages.pytibber
- python314Packages.pytibber.dist
