From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noxdir: 1.2.2 -> 1.2.3
Date: Fri, 30 Oct 2026 11:36:31 +0000
Message-ID: <579051.c6521685066@nixpkgs.nixlore.dev>
In-Reply-To: <579051@nixpkgs.nixlore.dev>
References: <579051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579051#issuecomment-6521685066
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579051`
Commit: [`23214352654705d321fe84dc8907469a63d577a7`](https://github.com/NixOS/nixpkgs/commit/23214352654705d321fe84dc8907469a63d577a7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/23214352654705d321fe84dc8907469a63d577a7..pull/579051/head))
Merge: [`5192dc297e3779a660c61cb3e5e5b4247c291c0b`](https://github.com/NixOS/nixpkgs/commit/5192dc297e3779a660c61cb3e5e5b4247c291c0b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41046622982/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pk90c0lfb929prqzp983r992mygv152b-noxdir-1.2.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q4p88caxdnn1j9xm1z266n334j4wv6r7-noxdir-1.2.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n3j38jh3nvm8n1ayscjjbxciv7iwjdfx-noxdir-1.2.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- noxdir

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- noxdir

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- noxdir
