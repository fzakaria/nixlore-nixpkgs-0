From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-backend: 0.2.4 -> 0.3.0
Date: Thu, 19 Nov 2026 00:33:51 +0000
Message-ID: <589874.c6995893286@nixpkgs.nixlore.dev>
In-Reply-To: <589874@nixpkgs.nixlore.dev>
References: <589874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589874#issuecomment-6995893286
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589874`
Commit: [`ee4bb2df2bfe876512087de2cbee4c4acd69c75e`](https://github.com/NixOS/nixpkgs/commit/ee4bb2df2bfe876512087de2cbee4c4acd69c75e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ee4bb2df2bfe876512087de2cbee4c4acd69c75e..pull/589874/head))
Merge: [`a8f26a32a3bb7d1c3bb2d59e5ac80385a59dfa2d`](https://github.com/NixOS/nixpkgs/commit/a8f26a32a3bb7d1c3bb2d59e5ac80385a59dfa2d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44426455532/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ld2fy43irq54vybskldanp4ddc8lfppq-terraform-backend-0.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c3m82z8b43y5pi3ny810cv8n11x5bisc-terraform-backend-0.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- terraform-backend

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- terraform-backend

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- terraform-backend
