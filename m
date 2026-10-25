From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.azure-mgmt-datafactory: 9.3.0 -> 10.0.0
Date: Sun, 25 Oct 2026 04:31:58 +0000
Message-ID: <541957.c6393466857@nixpkgs.nixlore.dev>
In-Reply-To: <541957@nixpkgs.nixlore.dev>
References: <541957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541957#issuecomment-6393466857
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 541957 --eval local`
Commit: [`08393fcfc6a836e730c35a34e1004b19721c18f0`](https://github.com/NixOS/nixpkgs/commit/08393fcfc6a836e730c35a34e1004b19721c18f0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/08393fcfc6a836e730c35a34e1004b19721c18f0..pull/541957/head))
Merge: [`780407078ba7347d1a23c81a5329a0813bf0b282`](https://github.com/NixOS/nixpkgs/commit/780407078ba7347d1a23c81a5329a0813bf0b282)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40161259785/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2k97y3c9c9dmn9gp6y344aq804jf7smy-python3.14-azure-mgmt-datafactory-10.0.0 \
  /nix/store/w4wj0q6r5ibw6jcwg02lk4sjyiyys76d-python3.13-azure-mgmt-datafactory-10.0.0 \
  /nix/store/cni4n02qbcq1vpxzfahnkc2hzmk0194f-python3.14-azure-mgmt-datafactory-10.0.0-dist \
  /nix/store/vmph5x7kw86lfwiwya9cn72m92b7rzln-python3.13-azure-mgmt-datafactory-10.0.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1fvg2hiph52fcr3x208viza7bmp4bqid-python3.14-azure-mgmt-datafactory-10.0.0 \
  /nix/store/7xnjvi0l89z9qhxj2bqzdv6a5mrznl8z-python3.13-azure-mgmt-datafactory-10.0.0-dist \
  /nix/store/4giw5iqam8rmn06591n03ji4q34dwc4v-python3.13-azure-mgmt-datafactory-10.0.0 \
  /nix/store/91pdmvawbhz4j4wfg79asl655lr3bzbd-python3.14-azure-mgmt-datafactory-10.0.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j2zcnmxm26g4l056z4vl2ikmjb2j80pl-python3.14-azure-mgmt-datafactory-10.0.0 \
  /nix/store/zkdddxfgs7mi88a8753qlgm336fxlihs-python3.13-azure-mgmt-datafactory-10.0.0-dist \
  /nix/store/skhhyhr4c4kw6z7iypm3in2pd8rhdw8j-python3.14-azure-mgmt-datafactory-10.0.0-dist \
  /nix/store/dbhj1g8in93a6xwlvm0i5s6w4ska6b6m-python3.13-azure-mgmt-datafactory-10.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.azure-mgmt-datafactory
- python313Packages.azure-mgmt-datafactory

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.azure-mgmt-datafactory
- python314Packages.azure-mgmt-datafactory

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.azure-mgmt-datafactory
- python314Packages.azure-mgmt-datafactory
