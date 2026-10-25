From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roswell: 26.10.117 -> 26.10.119
Date: Sun, 25 Oct 2026 09:44:19 +0000
Message-ID: <577761.c6396096860@nixpkgs.nixlore.dev>
In-Reply-To: <577761@nixpkgs.nixlore.dev>
References: <577761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577761#issuecomment-6396096860
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 577761`
Commit: [`9b18c495647447e5775ad01ccaed9c3d97e1dbd4`](https://github.com/NixOS/nixpkgs/commit/9b18c495647447e5775ad01ccaed9c3d97e1dbd4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9b18c495647447e5775ad01ccaed9c3d97e1dbd4..pull/577761/head))
Merge: [`9eda9163c7267a464e2260f5ab142d7c89b3239b`](https://github.com/NixOS/nixpkgs/commit/9eda9163c7267a464e2260f5ab142d7c89b3239b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40181436728/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/py585nsjinxh8b31rkr60wn3vb3s5d21-roswell-26.10.118
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/imbgxbh207kgvl1n30xclfl8w57sjy2x-roswell-26.10.118
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x3c20gsi7dsx5hyjkgvqzf2yl60v89lq-roswell-26.10.118
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- roswell

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- roswell

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- roswell
