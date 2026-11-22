From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] livekit-cli: 2.19.4 -> 2.20.1
Date: Sun, 22 Nov 2026 09:01:03 +0000
Message-ID: <591587.c7076877001@nixpkgs.nixlore.dev>
In-Reply-To: <591587@nixpkgs.nixlore.dev>
References: <591587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591587#issuecomment-7076877001
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591587`
Commit: [`8a1762ab303d95f6fa4309ccf356360fc9f90a63`](https://github.com/NixOS/nixpkgs/commit/8a1762ab303d95f6fa4309ccf356360fc9f90a63) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8a1762ab303d95f6fa4309ccf356360fc9f90a63..pull/591587/head))
Merge: [`0991b627b74207069417f6fbc08214f595675ff9`](https://github.com/NixOS/nixpkgs/commit/0991b627b74207069417f6fbc08214f595675ff9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45004063655/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mqdq9nxd2c51biwhk821ckwfpc90rk3d-livekit-cli-2.20.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d7d91bhwz4i6l2sy65rw4haa19qg0sli-livekit-cli-2.20.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4wvcc68hawkl60n3x1a9sfwv3v3jgah8-livekit-cli-2.20.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- livekit-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- livekit-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- livekit-cli
