From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] checkpwn: 0.6.3 -> 0.6.4
Date: Fri, 27 Nov 2026 04:01:16 +0000
Message-ID: <593918.c7209454462@nixpkgs.nixlore.dev>
In-Reply-To: <593918@nixpkgs.nixlore.dev>
References: <593918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593918#issuecomment-7209454462
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593918`
Commit: [`65d0f68fd4be61bddef5325b669b1ba6c92ccd56`](https://github.com/NixOS/nixpkgs/commit/65d0f68fd4be61bddef5325b669b1ba6c92ccd56) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/65d0f68fd4be61bddef5325b669b1ba6c92ccd56..pull/593918/head))
Merge: [`c9b104c0e3154398ce312b165d8e421546a551e8`](https://github.com/NixOS/nixpkgs/commit/c9b104c0e3154398ce312b165d8e421546a551e8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45936804373/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ypwbddb08wcwhxyyzpcrlzsy7n8f7gxv-checkpwn-0.6.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l4adac8kqnf0p3vvwz8vx67wnpvwc1fg-checkpwn-0.6.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kqva11f0caf69qfypya4vw060v7x2rcq-checkpwn-0.6.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- checkpwn

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- checkpwn

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- checkpwn
