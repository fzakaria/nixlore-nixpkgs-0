From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gg-jj: 0.39.1 -> 0.46.0
Date: Thu, 22 Oct 2026 18:37:55 +0000
Message-ID: <562768.c6348404055@nixpkgs.nixlore.dev>
In-Reply-To: <562768@nixpkgs.nixlore.dev>
References: <562768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562768#issuecomment-6348404055
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 562768`
Commit: [`3461b1ce92cf0b918f3310e3d1a1d9a5b8b94ad5`](https://github.com/NixOS/nixpkgs/commit/3461b1ce92cf0b918f3310e3d1a1d9a5b8b94ad5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3461b1ce92cf0b918f3310e3d1a1d9a5b8b94ad5..pull/562768/head))
Merge: [`41d02f5ddc33822fbc95baf0ab5085da19b7ca72`](https://github.com/NixOS/nixpkgs/commit/41d02f5ddc33822fbc95baf0ab5085da19b7ca72)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39828345921/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9aj0iild90rsllccw7j7b18rqwhdahhw-gg-0.45.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f4qnr7y9l6rbwvxh3vc4sfs60xf2fm7c-gg-0.45.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gg-jj

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gg-jj

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- gg-jj
