From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gomi: 1.10.1 -> 1.11.0
Date: Fri, 20 Nov 2026 20:33:26 +0000
Message-ID: <590927.c7049967794@nixpkgs.nixlore.dev>
In-Reply-To: <590927@nixpkgs.nixlore.dev>
References: <590927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590927#issuecomment-7049967794
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590927`
Commit: [`ee55049ec7942e564a107abf8e3b00db7ec04b3a`](https://github.com/NixOS/nixpkgs/commit/ee55049ec7942e564a107abf8e3b00db7ec04b3a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ee55049ec7942e564a107abf8e3b00db7ec04b3a..pull/590927/head))
Merge: [`8ce967e4b2c27681269eef6abb0a7970ff419637`](https://github.com/NixOS/nixpkgs/commit/8ce967e4b2c27681269eef6abb0a7970ff419637)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44811203172/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ip9r4dc1jn0k15h2q40284ssxa6m5i9z-gomi-1.11.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/31isw5bsfaldfz62ra25axnjw5qdr7km-gomi-1.11.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vkwwcisi4adbgjli11mai0ccnn7l1jzx-gomi-1.11.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gomi

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gomi

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gomi
