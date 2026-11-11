From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tt-burnin: 0.4.4 -> 0.4.5
Date: Wed, 11 Nov 2026 14:48:33 +0000
Message-ID: <584364.c6798983281@nixpkgs.nixlore.dev>
In-Reply-To: <584364@nixpkgs.nixlore.dev>
References: <584364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584364#issuecomment-6798983281
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 584364`
Commit: [`153e5a9538fc2e64273c96c0299c71c8eb8e7a25`](https://github.com/NixOS/nixpkgs/commit/153e5a9538fc2e64273c96c0299c71c8eb8e7a25) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/153e5a9538fc2e64273c96c0299c71c8eb8e7a25..pull/584364/head))
Merge: [`a62fc233080762467240d3cbdfe29dd2c0983c81`](https://github.com/NixOS/nixpkgs/commit/a62fc233080762467240d3cbdfe29dd2c0983c81)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43040711721/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8k0l7bn05x66d25crvzzgn51pyyz8p8c-tt-burnin-0.4.5-dist \
  /nix/store/x5m029gi424463a0n868y10h0zv3bv4g-tt-burnin-0.4.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z5bq4jcwzw9ncf61yq7xhzvgzf2g197i-tt-burnin-0.4.5-dist \
  /nix/store/psmjf9frmhx5mwjqbl0hpjh8g75vkjxy-tt-burnin-0.4.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/46smabx3q89bhp3qz9525828pwvkhygz-tt-burnin-0.4.5-dist \
  /nix/store/19a6ga14w8ayapav6h0g83ds5g77r0zi-tt-burnin-0.4.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tt-burnin

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tt-burnin

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tt-burnin
