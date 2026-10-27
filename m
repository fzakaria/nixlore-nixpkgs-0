From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anyzls: init
Date: Tue, 27 Oct 2026 00:07:42 +0000
Message-ID: <578341.c6430341873@nixpkgs.nixlore.dev>
In-Reply-To: <578341@nixpkgs.nixlore.dev>
References: <578341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578341#issuecomment-6430341873
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`6212f83`](https://github.com/Defelo/nixpkgs-review-gha/commit/6212f835e1fb85f049f2002315356c5bc33fc756))

Command: `nixpkgs-review pr 578341 --tests`
Commit: [`7ede832c0b2243a11962d067a31b21d32c14a8be`](https://github.com/NixOS/nixpkgs/commit/7ede832c0b2243a11962d067a31b21d32c14a8be) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7ede832c0b2243a11962d067a31b21d32c14a8be..pull/578341/head))
Merge: [`121ca37059cbd801a60294b01b47e6c3ffa5a5e1`](https://github.com/NixOS/nixpkgs/commit/121ca37059cbd801a60294b01b47e6c3ffa5a5e1)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/40419978652/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/fh6a639wv2cfps48x922rw4fbggzz7ja-anyzig-2026_10_23 \
  /nix/store/20393sa7ddcsam1z9rfbwvz21l8hqpgv-anyzls-2026_10_23
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/47alhhxj9prgnxx47b3g359cavri5q0w-anyzls-2026_10_23 \
  /nix/store/64awjbd605kxbfbqxrk8s3qblh2pkk3g-anyzig-2026_10_23
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/qqgspiw6i3h9pdlvb5i7njxf38jw2rkx-anyzls-2026_10_23 \
  /nix/store/vx879ijv1x9qkrn3di3kx20p1yj3mxn6-anyzig-2026_10_23
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- anyzig
- anyzls

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- anyzls
- anyzig

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- anyzig
- anyzls
