From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ctx7: 0.5.14 -> 0.8.0
Date: Mon, 19 Oct 2026 11:09:21 +0000
Message-ID: <575731.c6265810940@nixpkgs.nixlore.dev>
In-Reply-To: <575731@nixpkgs.nixlore.dev>
References: <575731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575731#issuecomment-6265810940
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575731`
Commit: [`fb69aaf24ed0218d0932eb541bcb93a4bbc68a05`](https://github.com/NixOS/nixpkgs/commit/fb69aaf24ed0218d0932eb541bcb93a4bbc68a05) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fb69aaf24ed0218d0932eb541bcb93a4bbc68a05..pull/575731/head))
Merge: [`177dd5b3e9ed06649a2b5095ae31319aaf0f5319`](https://github.com/NixOS/nixpkgs/commit/177dd5b3e9ed06649a2b5095ae31319aaf0f5319)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39241328686/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yd35xzql73pl4dafg1gb8drqns5b8mxl-ctx7-0.8.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qd797w1b5vz3h322s2wynf4l6gk1p0nb-ctx7-0.8.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ycyqnkqknaaxh83rzya353kqpd6f5h93-ctx7-0.8.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ctx7

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ctx7

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ctx7
