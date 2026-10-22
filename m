From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gifsicle: 1.96 -> 1.98
Date: Thu, 22 Oct 2026 05:09:28 +0000
Message-ID: <573432.c6333236073@nixpkgs.nixlore.dev>
In-Reply-To: <573432@nixpkgs.nixlore.dev>
References: <573432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573432#issuecomment-6333236073
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 573432`
Commit: [`ff78a809e868135f86f30583cb2fade6f54e8df4`](https://github.com/NixOS/nixpkgs/commit/ff78a809e868135f86f30583cb2fade6f54e8df4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ff78a809e868135f86f30583cb2fade6f54e8df4..pull/573432/head))
Merge: [`e256d0163e2da5938ce0c4625ca7d200386679ce`](https://github.com/NixOS/nixpkgs/commit/e256d0163e2da5938ce0c4625ca7d200386679ce)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39427725986/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/icnv1fgi2kmbkpiwm66zwd9f90xb79qj-gifsicle-1.97 \
  /nix/store/5wbmhfqmvhzq9lm61ff98zzg8li403hm-image_optim-0.31.4 \
  /nix/store/bhq4l6f1w2wxsqmwpjq2scy3wrcj23zn-discourse-2026.9.0 \
  /nix/store/g9cnd8ixcl8hj70dsgxgakzsmcrz8ih5-discourse-2026.9.0 \
  /nix/store/b84ng9iqscbkn0m54a8wdnnk0fc3y1gq-mtPaint-3.50.14
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jg819gh993y99qymb5k3nlxndb023gxs-discourse-2026.9.0 \
  /nix/store/p5zsrbrc6w6amrp15xricrdyi4cvc3l1-discourse-2026.9.0 \
  /nix/store/0rnh9w14jhdgshaws8a7dmxz5rprg7ln-image_optim-0.31.4 \
  /nix/store/ikp5z6p2bjv5728asavjr30rx74yx5w2-gifsicle-1.97 \
  /nix/store/af0rzqa1wz2bqr8z7cqcxwpqdb4w72b1-mtPaint-3.50.14
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bc7m9yr415341mmfs237wxhbccjmwg1r-image_optim-0.31.4 \
  /nix/store/wk1af4m5gn8b7f1f4jymfhkn4g85382q-gifsicle-1.97
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- gifsicle
- image_optim
- mtpaint
- discourse
- discourseAllPlugins

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- gifsicle
- image_optim
- mtpaint
- discourse
- discourseAllPlugins

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- gifsicle
- image_optim
