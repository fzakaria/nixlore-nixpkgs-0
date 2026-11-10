From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miasma: use system aws-lc
Date: Tue, 10 Nov 2026 05:15:25 +0000
Message-ID: <585833.c6759645325@nixpkgs.nixlore.dev>
In-Reply-To: <585833@nixpkgs.nixlore.dev>
References: <585833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585833#issuecomment-6759645325
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 585833`
Commit: [`dc7c110d05424e6e2fcef2de31c2ed5d77596a48`](https://github.com/NixOS/nixpkgs/commit/dc7c110d05424e6e2fcef2de31c2ed5d77596a48) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dc7c110d05424e6e2fcef2de31c2ed5d77596a48..pull/585833/head))
Merge: [`541204e4a83aaf3e4cd7a991a50f94ace9aa54cf`](https://github.com/NixOS/nixpkgs/commit/541204e4a83aaf3e4cd7a991a50f94ace9aa54cf)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42760271215/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7n3867f9miby6fva7fw6vrfnfk4h7x1a-miasma-0.4.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/88dmr5hahv1lwxb5nl2gn2xipwfzbp9r-miasma-0.4.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nshh1wmb7c025jsi4ivr9x7yfab5af83-miasma-0.4.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- miasma

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- miasma

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- miasma
