From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] screenly-cli: 1.2.1 -> 26.11.0
Date: Thu, 22 Oct 2026 17:47:01 +0000
Message-ID: <563353.c6347373972@nixpkgs.nixlore.dev>
In-Reply-To: <563353@nixpkgs.nixlore.dev>
References: <563353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563353#issuecomment-6347373972
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 563353`
Commit: [`f01ad6f1994a626f94a0349c7c34e557f95f491d`](https://github.com/NixOS/nixpkgs/commit/f01ad6f1994a626f94a0349c7c34e557f95f491d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f01ad6f1994a626f94a0349c7c34e557f95f491d..pull/563353/head))
Merge: [`04a86242316a0377ba1053ca89dcc087fd4fc39f`](https://github.com/NixOS/nixpkgs/commit/04a86242316a0377ba1053ca89dcc087fd4fc39f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39818037928/attempts/1

Download packages from cache:

- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sdzm76id0m87zv3gf8pxc044d8jma5z4-screenly-cli-26.9.0
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- screenly-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- screenly-cli

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- screenly-cli
