From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zellij: de-vendor libssh2
Date: Mon, 14 Sep 2026 19:57:16 +0000
Message-ID: <563308.c5669965024@nixpkgs.nixlore.dev>
In-Reply-To: <563308@nixpkgs.nixlore.dev>
References: <563308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563308#issuecomment-5669965024
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d5406bd`](https://github.com/Defelo/nixpkgs-review-gha/commit/d5406bd898086f9664e811afd875cd573ad6f860))

Command: `nixpkgs-review pr 563308 --pkgs=pkgsStatic --package=zellij`
Commit: [`c5a3b4fb26ace55d6ef07543f7ebe516b04042b5`](https://github.com/NixOS/nixpkgs/commit/c5a3b4fb26ace55d6ef07543f7ebe516b04042b5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c5a3b4fb26ace55d6ef07543f7ebe516b04042b5..pull/563308/head))
Merge: [`a30fd1296f935191a365e6315057066f7c5a4ffb`](https://github.com/NixOS/nixpkgs/commit/a30fd1296f935191a365e6315057066f7c5a4ffb)

Triggered by @hmenke (1903556)
Logs: https://github.com/hmenke/nixpkgs-review-gha/actions/runs/34888548083/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://hmenke.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    hmenke.cachix.org-1:Vxo5V5+3AoKc+zu/3MQaUqhPYtUfMwlu27jRYE3JZ/8=
  ' \
  /nix/store/7cdxmh6fm4hf1335kivap1ppq29qy3zj-zellij-0.45.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://hmenke.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    hmenke.cachix.org-1:Vxo5V5+3AoKc+zu/3MQaUqhPYtUfMwlu27jRYE3JZ/8=
  ' \
  /nix/store/20cad78wpglrlp627sky3yi9zwqyqa0c-zellij-0.45.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- pkgsStatic.zellij

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- pkgsStatic.zellij
