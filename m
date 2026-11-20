From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.infisicalsdk: 1.3.0 -> 1.4.1
Date: Fri, 20 Nov 2026 20:30:51 +0000
Message-ID: <590950.c7049916324@nixpkgs.nixlore.dev>
In-Reply-To: <590950@nixpkgs.nixlore.dev>
References: <590950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590950#issuecomment-7049916324
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590950`
Commit: [`1d75d5417d5209d42f98976ba10643f82223b2c5`](https://github.com/NixOS/nixpkgs/commit/1d75d5417d5209d42f98976ba10643f82223b2c5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1d75d5417d5209d42f98976ba10643f82223b2c5..pull/590950/head))
Merge: [`b2bffb1b5d39764155765eb9b68a9802f5e5325d`](https://github.com/NixOS/nixpkgs/commit/b2bffb1b5d39764155765eb9b68a9802f5e5325d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44810756745/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/10aimgsadiycjkmilxg0gw4yi07lvc32-python3.14-infisicalsdk-1.4.1-dist \
  /nix/store/c5588q0zsav6svv35dfmsk7c0hzn5lnf-python3.14-infisicalsdk-1.4.1 \
  /nix/store/prvmgi7y5qsrwlzc5phb6rrs426czqys-python3.13-infisicalsdk-1.4.1-dist \
  /nix/store/6bzypzx7zaaccbm8lflm6l3jynnqidwv-python3.13-infisicalsdk-1.4.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2pg536kqn3xzqmca3ciqg8drdz9j780a-python3.14-infisicalsdk-1.4.1 \
  /nix/store/vxxs406vnpqm4dqdl8q3h7aw6plbap1w-python3.14-infisicalsdk-1.4.1-dist \
  /nix/store/n42hdfrxz1mxby60633ncqkah5mm3hlw-python3.13-infisicalsdk-1.4.1 \
  /nix/store/xh5bpj05sdi1n748sazif108lplmh4ss-python3.13-infisicalsdk-1.4.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8vhnln8zyn819wl14c6p3hj7h87xc8zq-python3.14-infisicalsdk-1.4.1 \
  /nix/store/msirxdlc2faz2df0qkylrdr0znxlhp2c-python3.13-infisicalsdk-1.4.1-dist \
  /nix/store/1v7gvzs2whsyld0jj60d4mn38a7fybp2-python3.13-infisicalsdk-1.4.1 \
  /nix/store/asmjyxha17fcz4cz2r8dxqna2fpk7m21-python3.14-infisicalsdk-1.4.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.infisicalsdk
- python313Packages.infisicalsdk

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.infisicalsdk
- python313Packages.infisicalsdk

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.infisicalsdk
- python314Packages.infisicalsdk
