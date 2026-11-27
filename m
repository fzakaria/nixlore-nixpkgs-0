From: "MoraxycBot" <MoraxycBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: drop obsolete async_posix.h musl patch
Date: Fri, 27 Nov 2026 02:28:58 +0000
Message-ID: <593934.c7208162883@nixpkgs.nixlore.dev>
In-Reply-To: <593934@nixpkgs.nixlore.dev>
References: <593934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593934#issuecomment-7208162883
X-GitHub-Login: MoraxycBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 593934 -p pkgsMusl.openssl_4_1 -p pkgsCross.musl64.openssl_4_1`
Commit: [`6b9826b0368f484c05d40f09ac74ce2e8d813c8f`](https://github.com/NixOS/nixpkgs/commit/6b9826b0368f484c05d40f09ac74ce2e8d813c8f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6b9826b0368f484c05d40f09ac74ce2e8d813c8f..pull/593934/head))
Merge: [`0d66eec4e62c77f1f42c4dc170183699e0f59a86`](https://github.com/NixOS/nixpkgs/commit/0d66eec4e62c77f1f42c4dc170183699e0f59a86)

Logs: https://github.com/Moraxyc/nixpkgs-review-gha/actions/runs/45922271985/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/42a4fc2rdczvs7r0mwahh7rqk0cia3cd-openssl-4.1.0-bin \
  /nix/store/mk5fd6vijyqw9il0npaic7nwx7klzx6c-openssl-x86_64-unknown-linux-musl-4.1.0 \
  /nix/store/1jrpqilhxa566bzndvzli3cx7gwqm1zr-openssl-4.1.0-dev \
  /nix/store/as55chafabn0swa42yv24bp88mkk7lrm-openssl-4.1.0-man \
  /nix/store/8hprijx8lji29wj70pf4cs7wyg6f07n8-openssl-4.1.0 \
  /nix/store/ciw9rl1c50s20qa8405ic4nfrrgmy5w2-openssl-4.1.0-debug \
  /nix/store/m2swy5d026jdx67c1d7dgw6bnwda1lah-openssl-x86_64-unknown-linux-musl-4.1.0-man \
  /nix/store/mszzlwfwswik2l9aw60na99lbxizck7m-openssl-4.1.0-doc \
  /nix/store/ka7r1m5jjbj97z4sq9ck9wmclbbjimpa-openssl-x86_64-unknown-linux-musl-4.1.0-doc \
  /nix/store/ac3p8h152n2sys577yhlaxxf8xmq8vs1-openssl-x86_64-unknown-linux-musl-4.1.0-debug \
  /nix/store/7fvq4l0697yxq14vr2kk6k1jy089sg22-openssl-x86_64-unknown-linux-musl-4.1.0-dev \
  /nix/store/pkafhbv2f8xd1a2xp11vnxgfbgdp4p5q-openssl-x86_64-unknown-linux-musl-4.1.0-bin
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- pkgsCross.musl64.openssl_4_1
- pkgsMusl.openssl_4_1
