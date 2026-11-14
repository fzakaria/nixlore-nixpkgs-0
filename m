From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hermitcli: 0.55.1 -> 0.56.1
Date: Sat, 14 Nov 2026 08:58:20 +0000
Message-ID: <587649.c6874871868@nixpkgs.nixlore.dev>
In-Reply-To: <587649@nixpkgs.nixlore.dev>
References: <587649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587649#issuecomment-6874871868
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587649`
Commit: [`1742d04cae80ac950cf5cf819487d7e765ecce28`](https://github.com/NixOS/nixpkgs/commit/1742d04cae80ac950cf5cf819487d7e765ecce28) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1742d04cae80ac950cf5cf819487d7e765ecce28..pull/587649/head))
Merge: [`db92795f6cf70afdbaf271cd782099086b306fb6`](https://github.com/NixOS/nixpkgs/commit/db92795f6cf70afdbaf271cd782099086b306fb6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43577746221/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v5wni1fs5m5v4m5ffz95v7lpi96j3x3x-hermit-0.56.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x23mnvf230g1xm3byq49qcaym5jr6k88-hermit-0.56.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/di448n051cx4l9918lypyvf9klf11dmj-hermit-0.56.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hermitcli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hermitcli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- hermitcli
