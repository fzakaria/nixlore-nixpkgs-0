From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ifm-web: 4.1.2 -> 4.2.1
Date: Mon, 16 Nov 2026 23:13:20 +0000
Message-ID: <588849.c6932224812@nixpkgs.nixlore.dev>
In-Reply-To: <588849@nixpkgs.nixlore.dev>
References: <588849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588849#issuecomment-6932224812
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588849`
Commit: [`aa6cdb9b2006af4b79ef0806eabaeb62f07e32cf`](https://github.com/NixOS/nixpkgs/commit/aa6cdb9b2006af4b79ef0806eabaeb62f07e32cf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/aa6cdb9b2006af4b79ef0806eabaeb62f07e32cf..pull/588849/head))
Merge: [`013bec0bc79926b2464b385021d6cfb00339a8bc`](https://github.com/NixOS/nixpkgs/commit/013bec0bc79926b2464b385021d6cfb00339a8bc)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43976547579/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gkq8x09ry9khnws2b6snvcjfl3vw8fgc-ifm-4.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y1ha1ba7x80d48z20ihfappisy53nb58-ifm-4.2.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wn58nqhxszb0swnh63xx2z13r3db8hls-ifm-4.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ifm-web

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ifm-web

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ifm-web
