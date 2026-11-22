From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drupal: 11.4.12 -> 11.4.13
Date: Sun, 22 Nov 2026 20:44:13 +0000
Message-ID: <591677.c7085505612@nixpkgs.nixlore.dev>
In-Reply-To: <591677@nixpkgs.nixlore.dev>
References: <591677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591677#issuecomment-7085505612
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591677`
Commit: [`d27d91c7e278428eb22720a2a745c308fbca5924`](https://github.com/NixOS/nixpkgs/commit/d27d91c7e278428eb22720a2a745c308fbca5924) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d27d91c7e278428eb22720a2a745c308fbca5924..pull/591677/head))
Merge: [`5277c1112311176a423f77609bdd8f20af19a977`](https://github.com/NixOS/nixpkgs/commit/5277c1112311176a423f77609bdd8f20af19a977)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45067246577/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2vx5qg7xbfi4a3fy0a27cqrxnqv452cl-drupal-11.4.13
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/smmka0ihm60ky3dn1xngqs9cdx6kj2br-drupal-11.4.13
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a6vsbf0x1s3wjdwjr7fp3zxgich6m8bz-drupal-11.4.13
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- drupal

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- drupal

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- drupal
