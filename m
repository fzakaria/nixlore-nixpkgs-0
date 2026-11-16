From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubeseal: 0.40.0 -> 0.41.2
Date: Mon, 16 Nov 2026 22:20:29 +0000
Message-ID: <589043.c6931120568@nixpkgs.nixlore.dev>
In-Reply-To: <589043@nixpkgs.nixlore.dev>
References: <589043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589043#issuecomment-6931120568
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589043`
Commit: [`a9ab21abf7daceff6c392240b28261ee1203300f`](https://github.com/NixOS/nixpkgs/commit/a9ab21abf7daceff6c392240b28261ee1203300f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a9ab21abf7daceff6c392240b28261ee1203300f..pull/589043/head))
Merge: [`b94266981285610851a03ee268bd9efb99717d2c`](https://github.com/NixOS/nixpkgs/commit/b94266981285610851a03ee268bd9efb99717d2c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43967201882/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p6lzwzss5gxdkcbkiig5v6g3z392mqhq-kubeseal-0.41.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bnyfd7qbi8bc5w084c7xmsicb7sq7bdz-kubeseal-0.41.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hmnxkl73m797hh4wb267frl3aqq8x3ya-kubeseal-0.41.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kubeseal

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kubeseal

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- kubeseal
