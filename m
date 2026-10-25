From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-mfa3: 1.1.1 -> 1.1.2
Date: Sun, 25 Oct 2026 00:05:01 +0000
Message-ID: <577539.c6391202121@nixpkgs.nixlore.dev>
In-Reply-To: <577539@nixpkgs.nixlore.dev>
References: <577539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577539#issuecomment-6391202121
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 577539`
Commit: [`b459019f6d9a103a1c45c680b224eaf97070674b`](https://github.com/NixOS/nixpkgs/commit/b459019f6d9a103a1c45c680b224eaf97070674b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b459019f6d9a103a1c45c680b224eaf97070674b..pull/577539/head))
Merge: [`57f10efb69ce388be89f8042304666ea3a90a1b6`](https://github.com/NixOS/nixpkgs/commit/57f10efb69ce388be89f8042304666ea3a90a1b6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40144493793/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f53fp0nlyl35093cvrw5c037dnsyks9y-python3.13-django-mfa3-1.1.2-dist \
  /nix/store/dslf0ni08y4d3ihkdx2zhl5c0bqygmc7-python3.13-django-mfa3-1.1.2 \
  /nix/store/9sjvnd4ky9781bpxkq273h35vclpq61f-python3.14-django-mfa3-1.1.2 \
  /nix/store/ahgnrvdagznpabsmld7139dyxn7h3vcj-python3.14-django-mfa3-1.1.2-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g5k2xxifi06iszjmqcn0kwrcz1r90yhb-python3.14-django-mfa3-1.1.2-dist \
  /nix/store/p64bavi2c6i1a6hg0r8hh4w0hx361wn8-python3.14-django-mfa3-1.1.2 \
  /nix/store/q9gkax990papdidw0yjj3l1fsjpr65p7-python3.13-django-mfa3-1.1.2 \
  /nix/store/ibg7h63jbba97cqd6vnsiqkrnylvfwaa-python3.13-django-mfa3-1.1.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mh6fbwq42w5zsxhbc1zpjkywnlibx8j3-python3.13-django-mfa3-1.1.2-dist \
  /nix/store/jsb5vkjiizcwv4g99qpgrrg8wx0c7r9f-python3.14-django-mfa3-1.1.2-dist \
  /nix/store/bfvanmjg0hl3kpcjsjpzvzh4qbh1ddpc-python3.13-django-mfa3-1.1.2 \
  /nix/store/qjpd6s5mz9ywc5v4dgr9xm71x1v0sq8p-python3.14-django-mfa3-1.1.2
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- froide-govplan
- froide

  :white_check_mark: 2 packages built:

- python313Packages.django-mfa3
- python314Packages.django-mfa3

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- froide-govplan
- froide

  :white_check_mark: 2 packages built:

- python313Packages.django-mfa3
- python314Packages.django-mfa3

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- froide-govplan

  :white_check_mark: 2 packages built:

- python313Packages.django-mfa3
- python314Packages.django-mfa3
