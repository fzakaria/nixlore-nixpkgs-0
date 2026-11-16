From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stylelint: 17.16.0 -> 18.0.0-next.0
Date: Mon, 16 Nov 2026 22:39:25 +0000
Message-ID: <589016.c6931533758@nixpkgs.nixlore.dev>
In-Reply-To: <589016@nixpkgs.nixlore.dev>
References: <589016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589016#issuecomment-6931533758
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589016`
Commit: [`1560a505e3cbdcca03e026dfd398691a5c878c46`](https://github.com/NixOS/nixpkgs/commit/1560a505e3cbdcca03e026dfd398691a5c878c46) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1560a505e3cbdcca03e026dfd398691a5c878c46..pull/589016/head))
Merge: [`1e78b05aeb70f19cb045dc39c06bea931a8bc3ef`](https://github.com/NixOS/nixpkgs/commit/1e78b05aeb70f19cb045dc39c06bea931a8bc3ef)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43969179908/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/id6wxmx70s4ckfmzwapx05zcqg0gm2g1-stylelint-18.0.0-next.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bbdazq03bjhvm3jrv6x2g59kfk6ldgbd-stylelint-18.0.0-next.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/82ysayzw6bsxk5dpy2hsd7vkn67zmyps-stylelint-18.0.0-next.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- stylelint

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- stylelint

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- stylelint
