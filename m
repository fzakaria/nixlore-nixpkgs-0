From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vendir: 0.46.3 -> 0.47.0
Date: Sat, 28 Nov 2026 09:04:47 +0000
Message-ID: <594459.c7236999299@nixpkgs.nixlore.dev>
In-Reply-To: <594459@nixpkgs.nixlore.dev>
References: <594459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594459#issuecomment-7236999299
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594459`
Commit: [`af642d7fa05d3230c4ca86752e9d6887b04b398d`](https://github.com/NixOS/nixpkgs/commit/af642d7fa05d3230c4ca86752e9d6887b04b398d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/af642d7fa05d3230c4ca86752e9d6887b04b398d..pull/594459/head))
Merge: [`e831596f6f0ddb5639d1a498874363a1bd5ff91e`](https://github.com/NixOS/nixpkgs/commit/e831596f6f0ddb5639d1a498874363a1bd5ff91e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46127982812/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pp4vbpaphacap8ps895gc71jkqnvybcb-vendir-0.47.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cd5c2zsazsmng3raxf2ppbfmnr54drpm-vendir-0.47.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v660xzycvxnl0nsx59mifpv4an54zyn0-vendir-0.47.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vendir

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vendir

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vendir
