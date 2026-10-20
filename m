From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pysatochip: 0.18.7 -> 0.18.10
Date: Tue, 20 Oct 2026 05:18:18 +0000
Message-ID: <574800.c6283982337@nixpkgs.nixlore.dev>
In-Reply-To: <574800@nixpkgs.nixlore.dev>
References: <574800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574800#issuecomment-6283982337
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 574800`
Commit: [`5a1c31580a92ad551a3c25389255401c083c9ca5`](https://github.com/NixOS/nixpkgs/commit/5a1c31580a92ad551a3c25389255401c083c9ca5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5a1c31580a92ad551a3c25389255401c083c9ca5..pull/574800/head))
Merge: [`0a582bcf34850949729a595b8bf370d40864f424`](https://github.com/NixOS/nixpkgs/commit/0a582bcf34850949729a595b8bf370d40864f424)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39373453252/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v0cc8wlznzj55habyin16sabh3h1w9q6-python3.13-pysatochip-0.18.5-dist \
  /nix/store/f6dn3j339kbfyk703m8chiy958k4c9ng-electron-cash-4.4.6 \
  /nix/store/dzdxqaiwl057nx90rda4qd0y5xyjj6a7-python3.14-pysatochip-0.18.5-dist \
  /nix/store/c48l2mmh98r4i29cm9z4gw67zgb9cxvy-electron-cash-4.4.6-dist \
  /nix/store/q72xkj02kn93wgixl003fbigy4f3mr1k-python3.13-pysatochip-0.18.5 \
  /nix/store/mv4v76bfadf8xiydidzxw2zlvv9labqh-python3.14-pysatochip-0.18.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/17rd1y84hx5zps8881432s5b9gx0xkhy-electron-cash-4.4.6-dist \
  /nix/store/l20rhds9hi5hk7d71b6q72nwrhxy3chm-electron-cash-4.4.6 \
  /nix/store/cx9igzyi2kslxwrimk1zy7rhpf74snyx-python3.13-pysatochip-0.18.5-dist \
  /nix/store/8agdgk8wzmx04aq2lp6z82vpcx2ls503-python3.14-pysatochip-0.18.5 \
  /nix/store/rx7fj5awbwhc5y1p71djznzb9f1n8zam-python3.13-pysatochip-0.18.5 \
  /nix/store/knpxb77wxi04bd1smlbjpa0ckrscpzl4-python3.14-pysatochip-0.18.5-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dq4lvw9qdkbggk19yvfvdkxxfmd7cdah-python3.13-pysatochip-0.18.5-dist \
  /nix/store/mhj35s3wan61hn5nca4il4ygsb3nwynz-python3.14-pysatochip-0.18.5 \
  /nix/store/pii8238rvnr9viwp4j7g2vli14vzxiwf-python3.13-pysatochip-0.18.5 \
  /nix/store/vq1wdh0vyhv7rqd9pjr7dqz3cykpn2k9-python3.14-pysatochip-0.18.5-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.pysatochip
- python314Packages.pysatochip
- electron-cash

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.pysatochip
- python313Packages.pysatochip
- electron-cash

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- electron-cash

  :white_check_mark: 2 packages built:

- python313Packages.pysatochip
- python314Packages.pysatochip
