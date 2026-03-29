From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.google-cloud-asset: fix broken update
Date: Sun, 29 Mar 2026 02:57:41 +0000
Message-ID: <503915.c4149297549@nixpkgs.nixlore.dev>
In-Reply-To: <503915@nixpkgs.nixlore.dev>
References: <503915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503915#issuecomment-4149297549
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 503915`
Commit: [`3ac077c51f49f3d06499f9d2773202dd1f849392`](https://github.com/NixOS/nixpkgs/commit/3ac077c51f49f3d06499f9d2773202dd1f849392) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3ac077c51f49f3d06499f9d2773202dd1f849392..pull/503915/head))
Merge: [`d7e4f5aec34cdee37e48ea8d8e2a0ab7c3b547de`](https://github.com/NixOS/nixpkgs/commit/d7e4f5aec34cdee37e48ea8d8e2a0ab7c3b547de)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23699513910

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-503915-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/as5jfklm8pyy7nfg67h2ciy7bif0rjmz-python3.13-google-cloud-asset-4.2.0 \
  /nix/store/q6pbrj5cv57rz47kqczkfsv3arb40aix-python3.13-google-cloud-asset-4.2.0-dist \
  /nix/store/hjqb1j6ww0r7hpdgcllhm8f9r11vyvki-python3.14-google-cloud-asset-4.2.0 \
  /nix/store/jnfzwwmkmmfiv3lsyy515idw6ya1zrri-python3.14-google-cloud-asset-4.2.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-503915-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/8larkcszi62cmxg3xwgqikq07ypq257q-python3.13-google-cloud-asset-4.2.0 \
  /nix/store/apik4i2bfnfmsc7i23739917f4w3xr3m-python3.13-google-cloud-asset-4.2.0-dist \
  /nix/store/l88n63w7s6cx89vxkh2a19ijky2fki1c-python3.14-google-cloud-asset-4.2.0 \
  /nix/store/xpv3d65bvz8l96ld7i0ivjpgv5b1nz3a-python3.14-google-cloud-asset-4.2.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-503915-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/38dwf7gy4pl15wbsvrbxyr4y2gv6dblg-python3.13-google-cloud-asset-4.2.0 \
  /nix/store/y9169lq7n9pk2pypqgn32p3ncfjf1vfr-python3.13-google-cloud-asset-4.2.0-dist \
  /nix/store/3cxlg0kmmrr2gnplxhb027livqp4vrgr-python3.14-google-cloud-asset-4.2.0 \
  /nix/store/pp9l57gqyls449chnxjbxvnqb0nsvh62-python3.14-google-cloud-asset-4.2.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-503915-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/wdsfdmhks1n6nyhjg0wl8p6prcpgzjf4-python3.13-google-cloud-asset-4.2.0 \
  /nix/store/zwgdm40zk2cw2hamaws4x3zmhr6v0i4y-python3.13-google-cloud-asset-4.2.0-dist \
  /nix/store/08gdsbv1aq5rxqvig75fadfhc9gzx1nv-python3.14-google-cloud-asset-4.2.0 \
  /nix/store/h62n2pb8yxh1a32bnqppx27kd32xc0sg-python3.14-google-cloud-asset-4.2.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.google-cloud-asset
- python313Packages.google-cloud-asset.dist
- python314Packages.google-cloud-asset
- python314Packages.google-cloud-asset.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.google-cloud-asset
- python313Packages.google-cloud-asset.dist
- python314Packages.google-cloud-asset
- python314Packages.google-cloud-asset.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.google-cloud-asset
- python313Packages.google-cloud-asset.dist
- python314Packages.google-cloud-asset
- python314Packages.google-cloud-asset.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.google-cloud-asset
- python313Packages.google-cloud-asset.dist
- python314Packages.google-cloud-asset
- python314Packages.google-cloud-asset.dist
