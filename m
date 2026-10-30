From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snapraid: 15.0 -> 15.1
Date: Fri, 30 Oct 2026 07:30:48 +0000
Message-ID: <580115.c6517406974@nixpkgs.nixlore.dev>
In-Reply-To: <580115@nixpkgs.nixlore.dev>
References: <580115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580115#issuecomment-6517406974
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580115`
Commit: [`e63bc7b18ecaf9c944f0325a83b3f2613f8f0515`](https://github.com/NixOS/nixpkgs/commit/e63bc7b18ecaf9c944f0325a83b3f2613f8f0515) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e63bc7b18ecaf9c944f0325a83b3f2613f8f0515..pull/580115/head))
Merge: [`d6ab3e094b43c61676af99a6f7ee4eaa63dd99b2`](https://github.com/NixOS/nixpkgs/commit/d6ab3e094b43c61676af99a6f7ee4eaa63dd99b2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41019648145/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vzhqh6w2z1xzfhb85wa1y74yxwnfi3vv-snapraid-15.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m9y0kq1q6kxx8zshbif1n3ig6y8vrkfx-snapraid-15.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6f48qjp5hyvm0lanz8gl4ybf5965imrx-snapraid-15.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- snapraid

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- snapraid

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- snapraid
