From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwg-hello: 0.4.5 -> 0.5.0
Date: Mon, 19 Oct 2026 07:03:46 +0000
Message-ID: <575681.c6261642367@nixpkgs.nixlore.dev>
In-Reply-To: <575681@nixpkgs.nixlore.dev>
References: <575681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575681#issuecomment-6261642367
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575681`
Commit: [`954956e1537f9cfe6f0051cd0a5280432332b22c`](https://github.com/NixOS/nixpkgs/commit/954956e1537f9cfe6f0051cd0a5280432332b22c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/954956e1537f9cfe6f0051cd0a5280432332b22c..pull/575681/head))
Merge: [`2d0fb248a38a4ef8c3645ef13cfe05471853ab55`](https://github.com/NixOS/nixpkgs/commit/2d0fb248a38a4ef8c3645ef13cfe05471853ab55)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39213211355/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lqhwkbwmvxknlq9y426jzcs7nxrf805w-nwg-hello-0.5.0 \
  /nix/store/abpqsjwpbwxrdnpz4k9l1cid9f9q4qy2-nwg-hello-0.5.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mi0vpjhgvyfvm4iwhn5nnxqml7h08sgs-nwg-hello-0.5.0-dist \
  /nix/store/d1s4ca5n9crcpyraywgwy71hav3xc5pv-nwg-hello-0.5.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nwg-hello

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nwg-hello

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
