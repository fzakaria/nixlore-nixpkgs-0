From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bento: 1.21.1 -> 1.23.0
Date: Sun, 29 Nov 2026 07:02:22 +0000
Message-ID: <594813.c7252221341@nixpkgs.nixlore.dev>
In-Reply-To: <594813@nixpkgs.nixlore.dev>
References: <594813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594813#issuecomment-7252221341
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594813`
Commit: [`0e1d97f01baafa36e2c9ec48eacf26bc3012c753`](https://github.com/NixOS/nixpkgs/commit/0e1d97f01baafa36e2c9ec48eacf26bc3012c753) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0e1d97f01baafa36e2c9ec48eacf26bc3012c753..pull/594813/head))
Merge: [`8c28c79967601640daeb2e92063137729d1376c1`](https://github.com/NixOS/nixpkgs/commit/8c28c79967601640daeb2e92063137729d1376c1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46234309410/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5x3jbixsbi42gfv8va779k1c65d0k54l-bento-1.23.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z53hp6n2zc06n52gd1x7whzjxhwrm5rq-bento-1.23.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kgp9fj4rmhh2m6pdbsav9sxnswj179m9-bento-1.23.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- bento

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- bento

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- bento
