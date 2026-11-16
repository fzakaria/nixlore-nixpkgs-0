From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tflint-plugins.tflint-ruleset-aws: 0.49.0 -> 0.50.0
Date: Mon, 16 Nov 2026 21:34:47 +0000
Message-ID: <589122.c6930075374@nixpkgs.nixlore.dev>
In-Reply-To: <589122@nixpkgs.nixlore.dev>
References: <589122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589122#issuecomment-6930075374
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589122`
Commit: [`65802dd547ff78e17322f8dad55f661999e11045`](https://github.com/NixOS/nixpkgs/commit/65802dd547ff78e17322f8dad55f661999e11045) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/65802dd547ff78e17322f8dad55f661999e11045..pull/589122/head))
Merge: [`4584f515330556f7ac9c1e91253409eb9b481447`](https://github.com/NixOS/nixpkgs/commit/4584f515330556f7ac9c1e91253409eb9b481447)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43955996838/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gs7bakyz2b1v8kqdrb8r0wm56vv0pm0d-tflint-ruleset-aws-0.50.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n6f9vlczvlvfyxj67fchg4523z0fmd9p-tflint-ruleset-aws-0.50.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tflint-plugins.tflint-ruleset-aws

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tflint-plugins.tflint-ruleset-aws

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- tflint-plugins.tflint-ruleset-aws
