From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmtime_36: 36.0.20 -> 36.0.23
Date: Sun, 22 Nov 2026 08:42:09 +0000
Message-ID: <591605.c7076682127@nixpkgs.nixlore.dev>
In-Reply-To: <591605@nixpkgs.nixlore.dev>
References: <591605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591605#issuecomment-7076682127
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591605`
Commit: [`22218a555c5a5c0e323c154e01cd06845366a5bd`](https://github.com/NixOS/nixpkgs/commit/22218a555c5a5c0e323c154e01cd06845366a5bd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/22218a555c5a5c0e323c154e01cd06845366a5bd..pull/591605/head))
Merge: [`8642a19d77aa7f6474395ce281f5962b61f33d38`](https://github.com/NixOS/nixpkgs/commit/8642a19d77aa7f6474395ce281f5962b61f33d38)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45000447032/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pln2hwijhxlk0s33ywj8rv9yakvqr54b-wasmtime-36.0.23-dev \
  /nix/store/5rbsvpl4yfs8yl51z36c5jqmd1s6hzb4-wasmtime-36.0.23-lib \
  /nix/store/1h8drnxqipa6fmg3cwfibwadaxws8574-wasmtime-36.0.23
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/isk8i3315nw4f1xabkw7wppcxpsrha7b-wasmtime-36.0.23-lib \
  /nix/store/95i798xl9wjaqx7zw2f5bpghms0380zh-wasmtime-36.0.23-dev \
  /nix/store/11vq15anrs69j4qy0gz2n4nylv703a17-wasmtime-36.0.23
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ps58gx4wv59vdqf3xl79jqv5ik4syszi-wasmtime-36.0.23 \
  /nix/store/n653c6qlw4ivviywmkcydfcclvfw2f8y-wasmtime-36.0.23-lib \
  /nix/store/gc5i8bcj743fikigzdvd0a89gmih06k7-wasmtime-36.0.23-dev
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wasmtime_36

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- wasmtime_36

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- wasmtime_36
