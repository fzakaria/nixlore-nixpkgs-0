From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tektoncd-cli: 0.46.2 -> 0.47.0
Date: Sat, 14 Nov 2026 08:32:08 +0000
Message-ID: <587864.c6874582061@nixpkgs.nixlore.dev>
In-Reply-To: <587864@nixpkgs.nixlore.dev>
References: <587864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587864#issuecomment-6874582061
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587864`
Commit: [`6aed97aff1ba6789b31d96ba77d4de756c37d431`](https://github.com/NixOS/nixpkgs/commit/6aed97aff1ba6789b31d96ba77d4de756c37d431) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6aed97aff1ba6789b31d96ba77d4de756c37d431..pull/587864/head))
Merge: [`3ead9da89907251405568c31ea512b75de203ea8`](https://github.com/NixOS/nixpkgs/commit/3ead9da89907251405568c31ea512b75de203ea8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43575445511/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ggbm6g0b8b2wkr7q45kcq9s7kypfbhy2-tektoncd-cli-0.47.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/is6zpg8dbg3n972r0dsc694i931dcp16-tektoncd-cli-0.47.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4hj1dyc5d3wsn305yi2648z9hbhk4diq-tektoncd-cli-0.47.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tektoncd-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tektoncd-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tektoncd-cli
