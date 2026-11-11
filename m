From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby-mine: 2026.2.4 -> 2026.3
Date: Wed, 11 Nov 2026 12:21:02 +0000
Message-ID: <585987.c6795652324@nixpkgs.nixlore.dev>
In-Reply-To: <585987@nixpkgs.nixlore.dev>
References: <585987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585987#issuecomment-6795652324
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 585987`
Commit: [`25b146e6185ea6165e33d69f81bb826993585df3`](https://github.com/NixOS/nixpkgs/commit/25b146e6185ea6165e33d69f81bb826993585df3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/25b146e6185ea6165e33d69f81bb826993585df3..pull/585987/head))
Merge: [`cbb42ccb1e18a7383fe2df54a31ad9b4160fd7a4`](https://github.com/NixOS/nixpkgs/commit/cbb42ccb1e18a7383fe2df54a31ad9b4160fd7a4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43018407422/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/22y2lj0az2bk1qwn8fdbi1jcjwrks3c0-ruby-mine-2026.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qy5cjl9s4wrs2f4rfw87sbzg0kabgfl1-ruby-mine-2026.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ab9ysp6inx1dpc04z3js8y7508f3svqj-ruby-mine-2026.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ruby-mine

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ruby-mine

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ruby-mine
