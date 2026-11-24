From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.keyboard: 0.13.5-unstable-2023-01-31 -> 0.13.5
Date: Tue, 24 Nov 2026 20:42:06 +0000
Message-ID: <592587.c7143940234@nixpkgs.nixlore.dev>
In-Reply-To: <592587@nixpkgs.nixlore.dev>
References: <592587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592587#issuecomment-7143940234
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592587`
Commit: [`aeaae15468f94f3c33a6b5661da8c5eab6873354`](https://github.com/NixOS/nixpkgs/commit/aeaae15468f94f3c33a6b5661da8c5eab6873354) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/aeaae15468f94f3c33a6b5661da8c5eab6873354..pull/592587/head))
Merge: [`622e8c48a5b1b37a13469dcd5c844d02091a5cca`](https://github.com/NixOS/nixpkgs/commit/622e8c48a5b1b37a13469dcd5c844d02091a5cca)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45481024427/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z3h8ad4sha22h4k0cdld6l2lxq11fiw1-python3.14-keyboard-0.13.5-dist \
  /nix/store/s6dxrya6nsiah91haryfrw9rziyh9ni7-python3.13-keyboard-0.13.5-dist \
  /nix/store/n7cypi0na1nkl7961f9n68bgpl11b66h-python3.13-keyboard-0.13.5 \
  /nix/store/7idijvic2gwh6jlb5k385n1l6ninv0jl-pince-0.10.2 \
  /nix/store/vpgkdzi8jzfsl76ydsz9qn7rbn20bika-python3.14-keyboard-0.13.5 \
  /nix/store/fkpkblj6in1034jx8cxnmx07c4c0z1id-howdy-3.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/559jlf0bhk3l6nrhvy99ppjjqs72rnps-pince-0.10.2 \
  /nix/store/s7w1cnnyivfj5aa2kgnh1kwsbmfymqh7-python3.13-keyboard-0.13.5-dist \
  /nix/store/mfdwq2chsg4vpakjijrxjflps430ixhk-python3.14-keyboard-0.13.5-dist \
  /nix/store/2cxqpldyd6h7djj4j6jm1b2kfc25033m-python3.14-keyboard-0.13.5 \
  /nix/store/ksnmks6s1qd5hgm45blymhgvs0g1yl43-python3.13-keyboard-0.13.5
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.keyboard
- python314Packages.keyboard
- pince
- howdy

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.keyboard
- python314Packages.keyboard
- pince
