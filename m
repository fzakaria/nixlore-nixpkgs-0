From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytest-testmon: 2.2.0 -> 2.4.1
Date: Tue, 03 Nov 2026 08:48:41 +0000
Message-ID: <581618.c6599268408@nixpkgs.nixlore.dev>
In-Reply-To: <581618@nixpkgs.nixlore.dev>
References: <581618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581618#issuecomment-6599268408
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581618`
Commit: [`98f171192beb5469c0fb6c6f4e01f2743eff9dac`](https://github.com/NixOS/nixpkgs/commit/98f171192beb5469c0fb6c6f4e01f2743eff9dac) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/98f171192beb5469c0fb6c6f4e01f2743eff9dac..pull/581618/head))
Merge: [`a7829d7406c87d87ca155417d1796243c91fc0a5`](https://github.com/NixOS/nixpkgs/commit/a7829d7406c87d87ca155417d1796243c91fc0a5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41604915415/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7vsk8qsr0xz5xn0wjsjapsbdx4b86phk-python3.13-pytest-testmon-2.3.0b0-dist \
  /nix/store/6acpbyqw4vf5r5y763wqxsqynw7cp6q7-python3.14-pytest-testmon-2.3.0b0 \
  /nix/store/bk5af4c3xb2xcjlg3wmh47385awfdngm-python3.14-pytest-testmon-2.3.0b0-dist \
  /nix/store/0v4qnk1n9rp3m81fzaicy35mj7b0mmkx-python3.13-pytest-testmon-2.3.0b0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jfgf1b0ckynxny2yi374r7kbb9jxsjgs-python3.13-pytest-testmon-2.3.0b0 \
  /nix/store/gykdfms0c453khfrsvs6yr07jh9h5d5d-python3.13-pytest-testmon-2.3.0b0-dist \
  /nix/store/pwphx9118kdwhss9al58jf8jxm6qab23-python3.14-pytest-testmon-2.3.0b0-dist \
  /nix/store/vsf2cxgvdaz88hqhzqfrh5p3b61mx1rp-python3.14-pytest-testmon-2.3.0b0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/salv0m8af6nnagfvhc7ykak3arhfsmdk-python3.14-pytest-testmon-2.3.0b0 \
  /nix/store/qrw3pnxb8gyaihmkyb549id9r581mshv-python3.14-pytest-testmon-2.3.0b0-dist \
  /nix/store/zlwp9xy054rfby9q49n2qs565xr4r3iq-python3.13-pytest-testmon-2.3.0b0 \
  /nix/store/6f1k27a0b4g6g47p6lnvpgddv1xman24-python3.13-pytest-testmon-2.3.0b0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.pytest-testmon
- python313Packages.pytest-testmon

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.pytest-testmon
- python313Packages.pytest-testmon

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.pytest-testmon
- python314Packages.pytest-testmon
