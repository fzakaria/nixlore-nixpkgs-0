From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waypipe: 0.11.0 -> 0.11.3
Date: Fri, 23 Oct 2026 10:16:30 +0000
Message-ID: <553529.c6362638041@nixpkgs.nixlore.dev>
In-Reply-To: <553529@nixpkgs.nixlore.dev>
References: <553529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553529#issuecomment-6362638041
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 553529`
Commit: [`daf69d6a2bd7b476058d92a9f9cfdfc98312832e`](https://github.com/NixOS/nixpkgs/commit/daf69d6a2bd7b476058d92a9f9cfdfc98312832e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/daf69d6a2bd7b476058d92a9f9cfdfc98312832e..pull/553529/head))
Merge: [`26f5e39d5272a1ae79dfad9ff21c0a0d72728e4f`](https://github.com/NixOS/nixpkgs/commit/26f5e39d5272a1ae79dfad9ff21c0a0d72728e4f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39937073243/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sxzrc73q0v88wy2s901683vgqvrscm0y-waypipe-0.11.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/02gfi6wc6j0r5spjp57lnf2hgvg1sp3p-waypipe-0.11.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- waypipe

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- waypipe

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
