From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] commitizen: 4.19.3 -> 4.19.4
Date: Tue, 24 Nov 2026 07:37:55 +0000
Message-ID: <591887.c7125200151@nixpkgs.nixlore.dev>
In-Reply-To: <591887@nixpkgs.nixlore.dev>
References: <591887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591887#issuecomment-7125200151
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591887`
Commit: [`ab910048567f1d5b1e09ed9c407a42dd92fc526d`](https://github.com/NixOS/nixpkgs/commit/ab910048567f1d5b1e09ed9c407a42dd92fc526d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ab910048567f1d5b1e09ed9c407a42dd92fc526d..pull/591887/head))
Merge: [`e13959d7b850eb860d6195ff035e5cf8764551fd`](https://github.com/NixOS/nixpkgs/commit/e13959d7b850eb860d6195ff035e5cf8764551fd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45347801391/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/prf1l7l9i2zvc8srwylndh3xc0zwm0k3-commitizen-4.19.4-dist \
  /nix/store/wylcddxzirs20f5qdkg3llyzl36zckzl-commitizen-4.19.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/swqbk3qlwivzzrr3jqs14lx9hprcw5c5-commitizen-4.19.4-dist \
  /nix/store/b3bv7w5haq2z43989rhng31qnwgcvl2z-commitizen-4.19.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s053kn7zzyyrfzja90h0ydxc8mkhkjhf-commitizen-4.19.4-dist \
  /nix/store/qv0lbby2vn31ak905nr69cg419ff82j8-commitizen-4.19.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- commitizen

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- commitizen

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- commitizen
