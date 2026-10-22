From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] otb: 10.0-unstable-2025-12-11 -> 10.0.0-rc1
Date: Thu, 22 Oct 2026 09:47:22 +0000
Message-ID: <574517.c6337790072@nixpkgs.nixlore.dev>
In-Reply-To: <574517@nixpkgs.nixlore.dev>
References: <574517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574517#issuecomment-6337790072
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 574517`
Commit: [`c6e4958151034c954cbe45936c299d315502cc70`](https://github.com/NixOS/nixpkgs/commit/c6e4958151034c954cbe45936c299d315502cc70) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c6e4958151034c954cbe45936c299d315502cc70..pull/574517/head))
Merge: [`34eb7716c34a01f1fb179fe5c7c9969bcbdaf68d`](https://github.com/NixOS/nixpkgs/commit/34eb7716c34a01f1fb179fe5c7c9969bcbdaf68d)

Logs: https://github.com/imincik/nixpkgs-review-gha/actions/runs/39741776587/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/9463m0l546cr8v7vn8s05kqjraj9lncj-python3.14-pyotb-2.2.1 \
  /nix/store/v2b6knz1vc5s2c7ya50rm9vzx940lckl-python3.14-pyotb-2.2.1-dist \
  /nix/store/v78bn0f4hxwqmlnrnfwfvj9d2m1b2844-python3.13-pyotb-2.2.1 \
  /nix/store/wxlrxy4x7nm6fwlgk4ps6hm6ldrp0300-python3.13-pyotb-2.2.1-dist \
  /nix/store/0hsriqzdzv86m57kh83f2ril318iww1z-otb-10.0.0-rc1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/04djs0y9p86vlkpfshny7k7rddhwcy0c-python3.13-pyotb-2.2.1 \
  /nix/store/yj6rk0r7sr63b017s001b88nnpfdkgvw-python3.14-pyotb-2.2.1 \
  /nix/store/8b9jclpqmn392cvqqbk5v9wz1y435mdr-python3.14-pyotb-2.2.1-dist \
  /nix/store/7zw4xnd0zxhakvr1flppkh2zjjvgy1ws-python3.13-pyotb-2.2.1-dist \
  /nix/store/r0j7vwngy1zi0adndqx0c66kim9j1s1s-otb-10.0.0-rc1
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- otb
- python314Packages.pyotb
- python313Packages.pyotb

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- otb
- python314Packages.pyotb
- python313Packages.pyotb

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
