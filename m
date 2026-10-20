From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tensorly: 0.9.0 -> 0.10.0
Date: Tue, 20 Oct 2026 05:10:36 +0000
Message-ID: <574817.c6283885959@nixpkgs.nixlore.dev>
In-Reply-To: <574817@nixpkgs.nixlore.dev>
References: <574817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574817#issuecomment-6283885959
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 574817`
Commit: [`b34ce2956cdfd6861b42df67b77424b01d404cb6`](https://github.com/NixOS/nixpkgs/commit/b34ce2956cdfd6861b42df67b77424b01d404cb6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b34ce2956cdfd6861b42df67b77424b01d404cb6..pull/574817/head))
Merge: [`cf0ab9e74d1cd2cc807d7d14a6ade9b88c5af657`](https://github.com/NixOS/nixpkgs/commit/cf0ab9e74d1cd2cc807d7d14a6ade9b88c5af657)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39372275400/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l3drsz5nl9rrw9d8qacxx90yh4zlb9my-python3.13-tensorly-0.10.0-dist \
  /nix/store/33c395nrm9vvsan4fgiz471ap4c8g7lv-python3.14-tensorly-0.10.0 \
  /nix/store/w0kpqiia4fcgpsjvwzilrjn0li22wb68-python3.14-tensorly-0.10.0-dist \
  /nix/store/vw29jdfwrbc7ffavjj9xrw3k08y7wvan-python3.13-tensorly-0.10.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f9qq0bph8xxllkv5rngwybgv7szpaaw5-python3.14-tensorly-0.10.0 \
  /nix/store/znrqa6ncp924pvr8zqg1fmpfx88g9xmc-python3.13-tensorly-0.10.0-dist \
  /nix/store/d082dzgvp2l9aa7mgndvn8aaalx7vkh6-python3.14-tensorly-0.10.0-dist \
  /nix/store/vh2i18sh5dkpsv6szk3d0ngm29nivppk-python3.13-tensorly-0.10.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xqn3ic3qm7j44ix7qnkmavbghhb61q04-python3.14-tensorly-0.10.0 \
  /nix/store/b594qampg1mnvldb9sn7a7h66xfmh8zz-python3.14-tensorly-0.10.0-dist \
  /nix/store/0q57gnlxwjvhy903lzznpzz5vp00rn58-python3.13-tensorly-0.10.0-dist \
  /nix/store/kykq7wjhsg1qdfpmf2ddxg15h89h7aan-python3.13-tensorly-0.10.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.tensorly
- python313Packages.tensorly

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.tensorly
- python313Packages.tensorly

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.tensorly
- python314Packages.tensorly
