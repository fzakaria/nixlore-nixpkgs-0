From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.monai: 1.5.1 -> 1.5.2
Date: Sun, 01 Feb 2026 19:19:01 +0000
Message-ID: <485754.c3831797691@nixpkgs.nixlore.dev>
In-Reply-To: <485754@nixpkgs.nixlore.dev>
References: <485754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485754#issuecomment-3831797691
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 485754`
Commit: [`672ebe2aa5fe5449573dc552974e6dea955aca5d`](https://github.com/NixOS/nixpkgs/commit/672ebe2aa5fe5449573dc552974e6dea955aca5d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/672ebe2aa5fe5449573dc552974e6dea955aca5d..pull/485754/head))
Merge: [`ad10e4872b5e3537280f60e12d8fed03e149a39d`](https://github.com/NixOS/nixpkgs/commit/ad10e4872b5e3537280f60e12d8fed03e149a39d)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21568294864

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-485754-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ybpyn4vsfwajpfc53v5siwv30zmrzbgm-python3.13-monai-1.5.2 \
  /nix/store/yjl8i9aqwj4hvnrpm7b1lagcz5y4sqlk-python3.13-monai-1.5.2-dist \
  /nix/store/z4f1w8gwqxhqssvhpw0vddmg94xvkjjg-python3.14-monai-1.5.2 \
  /nix/store/qi9134ypa8yx4jpa1jxjinm0847bc1d2-python3.14-monai-1.5.2-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-485754-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/v6xyq38cfgs56h719xdmqhfi30r80vrl-python3.13-monai-1.5.2 \
  /nix/store/1q09jxx3v1dfif22p10wfq3wc42fvdr7-python3.13-monai-1.5.2-dist \
  /nix/store/c4w81hrn93yh2gn7pf6g9mcx2xhqwvpb-python3.14-monai-1.5.2 \
  /nix/store/86v5xd4xl3khfpkjf414dr285z3rbkj5-python3.14-monai-1.5.2-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-485754-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/w3g1s6flipn23fw75nv6jclbqam8jqpv-python3.13-monai-1.5.2 \
  /nix/store/9s612kjqrl9jm239pj5iwphs580k0j3w-python3.13-monai-1.5.2-dist \
  /nix/store/sv4cvm9x4knn1m0dmbnp38gkxjg8hsz7-python3.14-monai-1.5.2 \
  /nix/store/6pndj2vmnmz2n4gq097i0bdvgysnhica-python3.14-monai-1.5.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-485754-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/8v8j7dyjm8ivvfqzsjb40nmkqjn9c664-python3.13-monai-1.5.2 \
  /nix/store/zmvsz7mz1h0cbyn2msq7i126g9q85d24-python3.13-monai-1.5.2-dist \
  /nix/store/m4795q6z5iz59vx7sw2mns37x2xw469s-python3.14-monai-1.5.2 \
  /nix/store/8b02kq9vvyb485lpm0vj68shj71k3dhf-python3.14-monai-1.5.2-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.monai
- python313Packages.monai.dist
- python314Packages.monai
- python314Packages.monai.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.monai
- python313Packages.monai.dist
- python314Packages.monai
- python314Packages.monai.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.monai
- python313Packages.monai.dist
- python314Packages.monai
- python314Packages.monai.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.monai
- python313Packages.monai.dist
- python314Packages.monai
- python314Packages.monai.dist
