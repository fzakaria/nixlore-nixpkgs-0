From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] positron-bin: 2026.09.1-2 -> 2026.11.1-4
Date: Wed, 11 Nov 2026 12:47:49 +0000
Message-ID: <585873.c6796227129@nixpkgs.nixlore.dev>
In-Reply-To: <585873@nixpkgs.nixlore.dev>
References: <585873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585873#issuecomment-6796227129
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 585873`
Commit: [`4e8959c7c3164711b19eb3f99b9988bd258e1f3f`](https://github.com/NixOS/nixpkgs/commit/4e8959c7c3164711b19eb3f99b9988bd258e1f3f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4e8959c7c3164711b19eb3f99b9988bd258e1f3f..pull/585873/head))
Merge: [`4df858a819bbfeb5cd04ed6460e1b8dc829a6b3b`](https://github.com/NixOS/nixpkgs/commit/4df858a819bbfeb5cd04ed6460e1b8dc829a6b3b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43022427931/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5kpx2w42qsdickcli2f9x40qhy1bpflz-positron-bin-2026.11.1-4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lii9417pda683ajbl5vnf1f23k8xqxy9-positron-bin-2026.11.1-4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xvx1zq4w43jlgh356n8hdmpvrf3022qb-positron-bin-2026.11.1-4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- positron-bin

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- positron-bin

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- positron-bin
