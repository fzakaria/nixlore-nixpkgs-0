From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autotrace: 0.31.10 -> 0.31.11
Date: Sat, 14 Nov 2026 08:02:21 +0000
Message-ID: <587919.c6874243148@nixpkgs.nixlore.dev>
In-Reply-To: <587919@nixpkgs.nixlore.dev>
References: <587919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587919#issuecomment-6874243148
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587919`
Commit: [`42b8569e45d1379d76aec52ae816e5af1f7b59eb`](https://github.com/NixOS/nixpkgs/commit/42b8569e45d1379d76aec52ae816e5af1f7b59eb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/42b8569e45d1379d76aec52ae816e5af1f7b59eb..pull/587919/head))
Merge: [`505ab76ee65ee00827913ceda9611baa3721057f`](https://github.com/NixOS/nixpkgs/commit/505ab76ee65ee00827913ceda9611baa3721057f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43573608456/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z9m9vpbp6xz1h0pcc7kkbkdwqsdpgdhf-autotrace-0.31.11
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yp3xnx4g3g05xbcazn67wws01iwj0rmi-autotrace-0.31.11
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yxqbgzvhb5hb0l2s5xgm5g39ip0imrpx-autotrace-0.31.11
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- autotrace

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- autotrace

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- autotrace
