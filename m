From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pywiim: 2.3.16 -> 3.0.2
Date: Wed, 11 Nov 2026 11:23:41 +0000
Message-ID: <585699.c6794505707@nixpkgs.nixlore.dev>
In-Reply-To: <585699@nixpkgs.nixlore.dev>
References: <585699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585699#issuecomment-6794505707
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 585699`
Commit: [`b4b1b6f4434b9508596d937ae358e26fb4b7d4a9`](https://github.com/NixOS/nixpkgs/commit/b4b1b6f4434b9508596d937ae358e26fb4b7d4a9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b4b1b6f4434b9508596d937ae358e26fb4b7d4a9..pull/585699/head))
Merge: [`c9b0bcc6295a8664179c39b0a514eb6ba0d6c374`](https://github.com/NixOS/nixpkgs/commit/c9b0bcc6295a8664179c39b0a514eb6ba0d6c374)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43009616456/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8j1jkvxsf5w4jkrf8x0lwxa0xsa3sdml-music-assistant-2.10.9 \
  /nix/store/7jzpj04fn4sqrqqsygh9zf6pp3dwy7ag-python3.14-pywiim-3.0.2-dist \
  /nix/store/7hy5y96hdidhfrgdfnsdncljrq72aw5r-python3.14-pywiim-3.0.2 \
  /nix/store/xpfiy8wvfk1cqs7kgm566xwjjjl52wqp-python3.13-pywiim-3.0.2-dist \
  /nix/store/0w8ymdp0rhaq0mcxl9qrdmksjk33illv-music-assistant-2.10.9-dist \
  /nix/store/ab0x1v6g6gjy9grydsmc8pjdx9z9ncv4-python3.13-pywiim-3.0.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8mn1r5kwgxdjzfz3sc1rb0dziv24giqa-python3.14-pywiim-3.0.2-dist \
  /nix/store/8iv244w5zja498ym5k7b5fmg980q45wi-python3.14-pywiim-3.0.2 \
  /nix/store/jvk8xlwqi3d5vad33ikhnbc2fzi46lw4-python3.13-pywiim-3.0.2-dist \
  /nix/store/s0z0m5mxci3c189rkp5j5idnrcm2hcqy-python3.13-pywiim-3.0.2
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.pywiim
- python313Packages.pywiim
- music-assistant

---
### `aarch64-linux`

  :x: 1 package failed to build:

- music-assistant

  :white_check_mark: 2 packages built:

- python313Packages.pywiim
- python314Packages.pywiim
