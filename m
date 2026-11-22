From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fulcio: 1.10.0 -> 1.10.2
Date: Sun, 22 Nov 2026 21:01:19 +0000
Message-ID: <591645.c7085723752@nixpkgs.nixlore.dev>
In-Reply-To: <591645@nixpkgs.nixlore.dev>
References: <591645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591645#issuecomment-7085723752
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591645`
Commit: [`7d988dd30a2f5111d960ba6ef3a55cc5f27d5fb0`](https://github.com/NixOS/nixpkgs/commit/7d988dd30a2f5111d960ba6ef3a55cc5f27d5fb0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7d988dd30a2f5111d960ba6ef3a55cc5f27d5fb0..pull/591645/head))
Merge: [`afa4cb9d4c6bb7db559c9cb375fd83951d645c01`](https://github.com/NixOS/nixpkgs/commit/afa4cb9d4c6bb7db559c9cb375fd83951d645c01)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45069110317/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ngdas1v4rjcslc4dapixb5lywa2j859r-fulcio-1.10.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/91gcps8i0x1989wl65x960lf6skxr5r9-fulcio-1.10.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fulcio

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fulcio

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- fulcio
