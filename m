From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.opaque: fix version in python metadata
Date: Mon, 27 Jul 2026 12:10:55 +0000
Message-ID: <546274.c5091112571@nixpkgs.nixlore.dev>
In-Reply-To: <546274@nixpkgs.nixlore.dev>
References: <546274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546274#issuecomment-5091112571
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`def992f`](https://github.com/Defelo/nixpkgs-review-gha/commit/def992fc38d6c7fc93598c8af7c0ab519b547460))

Command: `nixpkgs-review pr 546274`
Commit: [`33a51a626dfca1d5ad9638a22f89f17143b0cf2e`](https://github.com/NixOS/nixpkgs/commit/33a51a626dfca1d5ad9638a22f89f17143b0cf2e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/33a51a626dfca1d5ad9638a22f89f17143b0cf2e..pull/546274/head))
Merge: [`c72130176cd73b9dcae99a23ae180f4d7e584c59`](https://github.com/NixOS/nixpkgs/commit/c72130176cd73b9dcae99a23ae180f4d7e584c59)

Logs: https://github.com/imincik/nixpkgs-review-gha/actions/runs/30264506073/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/hi0dfsdsxzzl5706cdr77n6apvj6snqf-python3.13-opaque-1.0.1-dist \
  /nix/store/a0fgxsfvz3vdgxklb0p47avc20va1y0b-python3.14-opaque-1.0.1-dist \
  /nix/store/z6hrv368491zgxb93x5smz2mmssli4k3-python3.13-opaque-1.0.1 \
  /nix/store/03v79i7n0q51v57m6i103fdnghqvn8m4-python3.14-opaque-1.0.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/j1mpiqsbb4xpwsfxkn9j7qc1971ncv9x-python3.14-opaque-1.0.1-dist \
  /nix/store/24ga638ky33kkixgh9f5iqbciq7vgjb5-python3.14-opaque-1.0.1 \
  /nix/store/g3x40imqz2xnrsrjc7g8zpv3842qzcgk-python3.13-opaque-1.0.1 \
  /nix/store/ll7cpdcri77rgqri2bchfarhrignl7i2-python3.13-opaque-1.0.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/kkz4s2xxszarc4wgj5z8ja235qy2pab2-python3.13-opaque-1.0.1-dist \
  /nix/store/08b6jxwh6g7vj1y9n0jgk5vvzbxcbs3p-python3.13-opaque-1.0.1 \
  /nix/store/zx1qy0wd81mrp7igm1db8hlrikw29456-python3.14-opaque-1.0.1 \
  /nix/store/f04yk6cllwgwpkip7cjcy109lkf3ljk9-python3.14-opaque-1.0.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.opaque
- python314Packages.opaque

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.opaque
- python314Packages.opaque

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- python313Packages.opaque
- python314Packages.opaque
