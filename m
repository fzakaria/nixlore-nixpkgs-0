From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lspx: init at 0.3.1
Date: Mon, 19 Oct 2026 16:37:38 +0000
Message-ID: <427318.c6272182753@nixpkgs.nixlore.dev>
In-Reply-To: <427318@nixpkgs.nixlore.dev>
References: <427318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427318#issuecomment-6272182753
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 427318`
Commit: [`0a084689538597a98f442d9997ea721446af7032`](https://github.com/NixOS/nixpkgs/commit/0a084689538597a98f442d9997ea721446af7032) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0a084689538597a98f442d9997ea721446af7032..pull/427318/head))
Merge: [`91d2e0c38376d3d0563a2edfbc7d2de5b1d9c1a2`](https://github.com/NixOS/nixpkgs/commit/91d2e0c38376d3d0563a2edfbc7d2de5b1d9c1a2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39286279416/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ykc4ch9h25wicdc5zsg4swwvdplvxwrh-lspx-0.3.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mx2pjcn0b2nvp95sjffbqx97cmvcb1l1-lspx-0.3.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qc07yj2sdpix205987j4p6al24j0ajij-lspx-0.3.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lspx

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- lspx

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- lspx
