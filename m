From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: 28.4.0 -> 29.0.0-dev
Date: Fri, 27 Nov 2026 23:12:55 +0000
Message-ID: <594166.c7229963975@nixpkgs.nixlore.dev>
In-Reply-To: <594166@nixpkgs.nixlore.dev>
References: <594166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594166#issuecomment-7229963975
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594166`
Commit: [`1ea12d7a3242d8ff353d2f7889f4061be49e9c22`](https://github.com/NixOS/nixpkgs/commit/1ea12d7a3242d8ff353d2f7889f4061be49e9c22) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1ea12d7a3242d8ff353d2f7889f4061be49e9c22..pull/594166/head))
Merge: [`81f7bf0156a31bd71d07bac01798e294afab0969`](https://github.com/NixOS/nixpkgs/commit/81f7bf0156a31bd71d07bac01798e294afab0969)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46079274221/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/byfrx5vknf03wrvvxrdi7gz0cl951v1s-gitea-29.0.0-dev-data \
  /nix/store/ydk0ks6k5nydrk619dv55zzh8r88xww4-gitea-29.0.0-dev
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w1fjvjklgf7jphfjaq30hrls9wv44qnn-gitea-29.0.0-dev \
  /nix/store/mqwrpsckcdk75y3awz7asi9im0vdhzmb-gitea-29.0.0-dev-data
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mmrs06m2xjph2d2glwn6vfa7vpr6bkp3-gitea-29.0.0-dev-data \
  /nix/store/hi0kiwi04nsapjnyz14kagxq1l5d62js-gitea-29.0.0-dev
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gitea

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gitea

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gitea
