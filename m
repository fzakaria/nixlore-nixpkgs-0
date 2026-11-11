From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goose: 3.29.0 -> 3.30.0
Date: Wed, 11 Nov 2026 10:55:38 +0000
Message-ID: <586529.c6793937670@nixpkgs.nixlore.dev>
In-Reply-To: <586529@nixpkgs.nixlore.dev>
References: <586529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586529#issuecomment-6793937670
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586529`
Commit: [`bcb7cc456edd97f68452745979b800a7174ebf6a`](https://github.com/NixOS/nixpkgs/commit/bcb7cc456edd97f68452745979b800a7174ebf6a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bcb7cc456edd97f68452745979b800a7174ebf6a..pull/586529/head))
Merge: [`8df4b801c4d2b40fefc025111bf4add961dda279`](https://github.com/NixOS/nixpkgs/commit/8df4b801c4d2b40fefc025111bf4add961dda279)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43006714138/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zwz6r7130icly2v3kdjw3sk6g7izrkpf-goose-3.30.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bynldvbw81axjm2n5l0wink5glhybgv1-goose-3.30.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wi6kh5wx9w89d6m62y229nhgb92hl022-goose-3.30.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- goose

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- goose

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- goose
