From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.protobuf-py-ext: 0.3.0 -> 0.7.0
Date: Mon, 02 Nov 2026 10:15:09 +0000
Message-ID: <554131.c6574590787@nixpkgs.nixlore.dev>
In-Reply-To: <554131@nixpkgs.nixlore.dev>
References: <554131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554131#issuecomment-6574590787
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 554131`
Commit: [`acd288c070428ba2b6f2427f5436befee2299485`](https://github.com/NixOS/nixpkgs/commit/acd288c070428ba2b6f2427f5436befee2299485) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/acd288c070428ba2b6f2427f5436befee2299485..pull/554131/head))
Merge: [`33483f80cb1afaa01722d8a00cb30d55a4cc8197`](https://github.com/NixOS/nixpkgs/commit/33483f80cb1afaa01722d8a00cb30d55a4cc8197)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41425525205/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/96q5xapg6h6nkk90397x5icvh0b3f73h-python3.13-protobuf-py-ext-0.7.0-dist \
  /nix/store/g69brkm95ki7xbdc40q117368z3mcgzs-python3.14-protobuf-py-ext-0.7.0-dist \
  /nix/store/b0ki4mc14bc6skd4x6pcdjwj2x2k5mrx-python3.14-protobuf-py-ext-0.7.0 \
  /nix/store/lf1pi1ax8lm6cfd5z83wqgy098zxnl37-python3.13-protobuf-py-ext-0.7.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r0a76nviccnmd1m7m1bfykdk9zbjfhib-python3.14-protobuf-py-ext-0.7.0 \
  /nix/store/hm9psyl1c93ws9iqc3j88vqr6rjzk7a8-python3.13-protobuf-py-ext-0.7.0 \
  /nix/store/8klar3gwiw2600wisqc3kx7racvl78bc-python3.13-protobuf-py-ext-0.7.0-dist \
  /nix/store/yvz39z1zd35xn4da792crm73v1r575ym-python3.14-protobuf-py-ext-0.7.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pkac7kqf6nql3vwxn7bk4rw6v1d00n6r-python3.13-protobuf-py-ext-0.7.0-dist \
  /nix/store/jf8kq57jg774z1ppaxrd8zfrc392xnsv-python3.14-protobuf-py-ext-0.7.0 \
  /nix/store/9c75s1cp34xfslax6pcpjrm41jf6b6m6-python3.13-protobuf-py-ext-0.7.0 \
  /nix/store/f4cnc6x86dfjz1dmkm43v0wwjip3aps9-python3.14-protobuf-py-ext-0.7.0-dist
```
---
### `x86_64-linux`

  :x: 8 packages failed to build:

- python313Packages.connectrpc
- python313Packages.protobuf-py
- python314Packages.connectrpc
- python314Packages.e2b
- python314Packages.e2b-code-interpreter
- python314Packages.protobuf-py
- python313Packages.e2b
- python313Packages.e2b-code-interpreter

  :white_check_mark: 2 packages built:

- python313Packages.protobuf-py-ext
- python314Packages.protobuf-py-ext

---
### `aarch64-linux`

  :x: 8 packages failed to build:

- python313Packages.connectrpc
- python313Packages.protobuf-py
- python314Packages.connectrpc
- python314Packages.e2b
- python314Packages.e2b-code-interpreter
- python314Packages.protobuf-py
- python313Packages.e2b
- python313Packages.e2b-code-interpreter

  :white_check_mark: 2 packages built:

- python313Packages.protobuf-py-ext
- python314Packages.protobuf-py-ext

---
### `aarch64-darwin` (sandbox = true)

  :x: 8 packages failed to build:

- python313Packages.connectrpc
- python313Packages.e2b
- python313Packages.e2b-code-interpreter
- python313Packages.protobuf-py
- python314Packages.connectrpc
- python314Packages.e2b
- python314Packages.e2b-code-interpreter
- python314Packages.protobuf-py

  :white_check_mark: 2 packages built:

- python313Packages.protobuf-py-ext
- python314Packages.protobuf-py-ext
