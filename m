From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pywebview: 6.1 -> 6.2.1
Date: Sat, 31 Oct 2026 07:13:06 +0000
Message-ID: <510959.c6540479955@nixpkgs.nixlore.dev>
In-Reply-To: <510959@nixpkgs.nixlore.dev>
References: <510959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510959#issuecomment-6540479955
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 510959 --eval local`
Commit: [`7484ffeba0d62ae3ec90e3601b19cd27d3217392`](https://github.com/NixOS/nixpkgs/commit/7484ffeba0d62ae3ec90e3601b19cd27d3217392) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7484ffeba0d62ae3ec90e3601b19cd27d3217392..pull/510959/head))
Merge: [`595b59687e8c7e8c564bf42ac0cc9daf9d424d03`](https://github.com/NixOS/nixpkgs/commit/595b59687e8c7e8c564bf42ac0cc9daf9d424d03)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41177854888/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6jz6lipfv9ym4aygjz6xfzcf58bjzcm1-python3.13-pywebview-6.2.1 \
  /nix/store/x6wvdkg484vdzxd18v3wryhyswckg3r7-python3.14-pywebview-6.2.1-dist \
  /nix/store/6gd9mgcqib8jqifg5i233rlpk9m5bpp9-python3.13-pywebview-6.2.1-dist \
  /nix/store/jids1iwn7h3c61iznig2y3i7sgq2c3pc-python3.14-pywebview-6.2.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0znldlb9nsg6b04l4cpgk3dxr5xx6mbd-python3.14-pywebview-6.2.1-dist \
  /nix/store/p6jk3wpxfws4mp38hly1yb9q9w6iv2sw-python3.13-pywebview-6.2.1-dist \
  /nix/store/h0zyvvzfq6jqlw8f5l49cg8d8ygjbk8i-python3.13-pywebview-6.2.1 \
  /nix/store/vanhm7rz6zhvlrqccy80aprifdijci22-python3.14-pywebview-6.2.1
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.pywebview
- python313Packages.pywebview

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.pywebview
- python313Packages.pywebview

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 2 packages marked as broken and skipped:

- python313Packages.pywebview
- python314Packages.pywebview
