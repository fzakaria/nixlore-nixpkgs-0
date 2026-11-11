From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tartube-yt-dlp: 2.5.231 -> 2.5.253
Date: Wed, 11 Nov 2026 11:31:08 +0000
Message-ID: <584945.c6794651626@nixpkgs.nixlore.dev>
In-Reply-To: <584945@nixpkgs.nixlore.dev>
References: <584945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584945#issuecomment-6794651626
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 584945`
Commit: [`e508e2e06ffc91d5f10bd213790472ca82ce70af`](https://github.com/NixOS/nixpkgs/commit/e508e2e06ffc91d5f10bd213790472ca82ce70af) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e508e2e06ffc91d5f10bd213790472ca82ce70af..pull/584945/head))
Merge: [`ff6505e2e626af35af0bb74cae2a18ba6ebbf291`](https://github.com/NixOS/nixpkgs/commit/ff6505e2e626af35af0bb74cae2a18ba6ebbf291)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43012225811/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pqbf6h9bqqlnb9b5rlcw7sbb5jbgr1jk-tartube-2.5.253 \
  /nix/store/3j3nbvbzczjj2lj5si7f8f6q22n83qyj-tartube-2.5.253-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k55ggy3q3m8m07lgqlva2bjm6vld9xdz-tartube-2.5.253-dist \
  /nix/store/1ldl4jhfzzrz5nb7c3fcqx46h28cc7mg-tartube-2.5.253
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- tartube

  :white_check_mark: 1 package built:

- tartube-yt-dlp

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tartube

  :white_check_mark: 1 package built:

- tartube-yt-dlp
