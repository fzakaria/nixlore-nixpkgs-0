From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.primp: 2.0.1 -> 2.0.2
Date: Sat, 05 Dec 2026 05:59:22 +0000
Message-ID: <597752.c7433020927@nixpkgs.nixlore.dev>
In-Reply-To: <597752@nixpkgs.nixlore.dev>
References: <597752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597752#issuecomment-7433020927
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`4e26157`](https://github.com/Defelo/nixpkgs-review-gha/commit/4e26157014bd1c69d0854dbf54c243ef717f5549))

Command: `nixpkgs-review pr 597752`
Commit: [`679265b5b65795451e59341f773e04e23ca9836f`](https://github.com/NixOS/nixpkgs/commit/679265b5b65795451e59341f773e04e23ca9836f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/679265b5b65795451e59341f773e04e23ca9836f..pull/597752/head))
Merge: [`ce9448da4ae5a256d40bb250f4daa103a33dff73`](https://github.com/NixOS/nixpkgs/commit/ce9448da4ae5a256d40bb250f4daa103a33dff73)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/47485922194/attempts/1

Download packages from cache:

- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c0apgng8ygpjcx7n8mnhl28avxrg7gv1-python3.14-ddgs-9.16.1-dist \
  /nix/store/8a4668aa2bvki41jgprfphx48xbfcv1m-python3.14-primp-2.0.2-dist \
  /nix/store/fkwcz48wjxj8np86qb28dpmszlnqjyzi-python3.14-ddgs-9.16.1 \
  /nix/store/sqy8qnlpbhfijqwvxphwah0i3ba28j8f-python3.13-primp-2.0.2 \
  /nix/store/mbl47wjgqnvzs0ygcps6xamw39wi0hsd-python3.13-ddgs-9.16.1 \
  /nix/store/8gi2gi88znrfr8da3y3y83al1cg4jw0h-python3.13-primp-2.0.2-dist \
  /nix/store/vrvxkz61gdhsavhxpsxgc6xpn9z56bsy-newelle-1.6.2 \
  /nix/store/sm4d9zdj0ix8agl5dik5vw346lvgbba7-python3.14-primp-2.0.2 \
  /nix/store/0bvyk4c4gc82r6wpw9gijnkx3axrrxd9-open-webui-0.13.4-dist \
  /nix/store/ldmcwq3y7ak5b2gvdxj96gs31jbp58lg-python3.13-ddgs-9.16.1-dist \
  /nix/store/b4m0j5y0cyff95zxbiiai3amv43ipdml-open-webui-0.13.4
```
---
### `aarch64-linux`

  :x: 2 packages failed to build:

- oterm
- xsser

  :white_check_mark: 6 packages built:

- python313Packages.ddgs
- python313Packages.primp
- python314Packages.ddgs
- python314Packages.primp
- newelle
- open-webui
