From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.disposable-email-domains: 0.0.287 -> 0.0.292
Date: Sat, 07 Nov 2026 07:50:26 +0000
Message-ID: <584227.c6704119607@nixpkgs.nixlore.dev>
In-Reply-To: <584227@nixpkgs.nixlore.dev>
References: <584227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584227#issuecomment-6704119607
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 584227`
Commit: [`762df6aa54ee6ef78b69860cb740c56d23f182aa`](https://github.com/NixOS/nixpkgs/commit/762df6aa54ee6ef78b69860cb740c56d23f182aa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/762df6aa54ee6ef78b69860cb740c56d23f182aa..pull/584227/head))
Merge: [`aa66f01bd9acb6b174c70fb468b32b11eef63544`](https://github.com/NixOS/nixpkgs/commit/aa66f01bd9acb6b174c70fb468b32b11eef63544)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42350667616/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/74i187268rygrxhzpws7125fmnbz8mwg-python3.13-disposable-email-domains-0.0.292 \
  /nix/store/n3p87g9v7g9h3cy0dzkncf5v4pr69jc0-python3.13-disposable-email-domains-0.0.292-dist \
  /nix/store/bb9vcmgsg9gxszz08pa28xy6444y5axq-python3.14-disposable-email-domains-0.0.292-dist \
  /nix/store/by44nmf2nwm0gv2vhy0z1a6x6ji5i7ll-weblate-2026.9.1-static \
  /nix/store/cy69ralchyqibcv951fj2ahbcg0yndj8-weblate-2026.9.1-dist \
  /nix/store/ax8bwnrb1qkrpg8bf08yqkk4chb43051-weblate-2026.9.1 \
  /nix/store/39grwyv7fwymh0knl1c58f3b0h4cxb9m-python3.14-disposable-email-domains-0.0.292
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q1f3v5j6yqcg349pq9ww7cj5zvy6akq0-python3.13-disposable-email-domains-0.0.292 \
  /nix/store/6n3chqgga5w19c2xkr513gklfkbvrygx-weblate-2026.9.1-static \
  /nix/store/rzk5kkrvx6abdkbz71hn9s27dzjg293g-weblate-2026.9.1-dist \
  /nix/store/nzb8r4vs3lbpc92miqp9665jl12x6s62-python3.14-disposable-email-domains-0.0.292-dist \
  /nix/store/15k8yfgkwf4x7xfj4skhklk52j30fi0b-weblate-2026.9.1 \
  /nix/store/k1rn8cfwa21i6z4vwxh7h7acwz2daz0g-python3.14-disposable-email-domains-0.0.292 \
  /nix/store/hs965dxnmpy5wpmk9jszzx34f8issrrl-python3.13-disposable-email-domains-0.0.292-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f50bck3h76iw6866pwwa7clfh2n8xv28-python3.13-disposable-email-domains-0.0.292-dist \
  /nix/store/jxp8grfnclfn1bq3imjp05v9mb1l47yn-python3.13-disposable-email-domains-0.0.292 \
  /nix/store/4gj8zsbwvamc34vl6af1vhqiz563afaj-python3.14-disposable-email-domains-0.0.292-dist \
  /nix/store/9f89y9rgrgbv9r22xc1ljiridmspz5z0-python3.14-disposable-email-domains-0.0.292
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.disposable-email-domains
- python314Packages.disposable-email-domains
- weblate

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.disposable-email-domains
- python314Packages.disposable-email-domains
- weblate

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.disposable-email-domains
- python314Packages.disposable-email-domains
