From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rush-parallel: 0.9.0 -> 0.11.0
Date: Thu, 22 Oct 2026 18:18:07 +0000
Message-ID: <562669.c6347997365@nixpkgs.nixlore.dev>
In-Reply-To: <562669@nixpkgs.nixlore.dev>
References: <562669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562669#issuecomment-6347997365
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 562669`
Commit: [`be29fad873ac1fd6006c04f8df0e190f23d4709c`](https://github.com/NixOS/nixpkgs/commit/be29fad873ac1fd6006c04f8df0e190f23d4709c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/be29fad873ac1fd6006c04f8df0e190f23d4709c..pull/562669/head))
Merge: [`ad245fa6c612de32ecab26c774d655380e3dbd9e`](https://github.com/NixOS/nixpkgs/commit/ad245fa6c612de32ecab26c774d655380e3dbd9e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39829275829/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/47mrw2h47sy885ix8xag9yzw1p6v3rn8-rush-parallel-0.11.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gz0px8v62y74makrcihj9xmc02gkg35i-rush-parallel-0.11.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pyadi97l47xsjvmkf4n35h6pc3ri1mwj-rush-parallel-0.11.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rush-parallel

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rush-parallel

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- rush-parallel
