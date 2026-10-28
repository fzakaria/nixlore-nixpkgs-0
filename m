From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libetebase: use libsodium over vendored version
Date: Wed, 28 Oct 2026 14:05:52 +0000
Message-ID: <571118.c6471142596@nixpkgs.nixlore.dev>
In-Reply-To: <571118@nixpkgs.nixlore.dev>
References: <571118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571118#issuecomment-6471142596
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 571118`
Commit: [`60d6c1090140b94de3ecc3dfe0927594965ac2e1`](https://github.com/NixOS/nixpkgs/commit/60d6c1090140b94de3ecc3dfe0927594965ac2e1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/60d6c1090140b94de3ecc3dfe0927594965ac2e1..pull/571118/head))
Merge: [`dd3f6b0c8fcee4374f9582a06f44b55f2fa9ea53`](https://github.com/NixOS/nixpkgs/commit/dd3f6b0c8fcee4374f9582a06f44b55f2fa9ea53)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/40698657656/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/x9d4fc7l5q99x3zjr7gjvbyn7fs39xgs-kdepim-runtime-26.08.2-devtools \
  /nix/store/vibq9qiz83arnx0073iqa4ffzwmpdfmh-merkuro-26.08.2-devtools \
  /nix/store/14zhqrrppbz7vds46p0fnr7fspmf9xkl-merkuro-26.08.2 \
  /nix/store/am9ba8wg4k17vzpp3zsfxdmdh6zil0jw-kdepim-runtime-26.08.2 \
  /nix/store/4aml1ij6556971ryv2a3wrxkhl8gs1k5-merkuro-26.08.2-debug \
  /nix/store/jxnx8y72x2rj0ljpq4ira95bbj3w1gwb-libetebase-0.5.8 \
  /nix/store/vjh5qwb5jx2lb3h5gws21dfj3jdvr3ch-merkuro-26.08.2-dev \
  /nix/store/h2zwlv61xkvirscgn8k0rydj3sxha8wp-kdepim-runtime-26.08.2-debug \
  /nix/store/1h8sz93p0l4wjsn973cw53gsjknqis74-kdepim-runtime-26.08.2-dev
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/f5vr39yy4kn8v7fi939jjmbsfjscm0j1-merkuro-26.08.2-debug \
  /nix/store/zy8bgsl3njs92v5z4wxg5cflazzb3k79-kdepim-runtime-26.08.2-dev \
  /nix/store/kvi5zzdisp63dy9m1dvpl264zjnm6fjq-merkuro-26.08.2 \
  /nix/store/q8237jijg9yd96zy27camm6jynwlx5im-kdepim-runtime-26.08.2 \
  /nix/store/qxy7b22yjqv9fc4slbbdxq3dc2p4ws9w-kdepim-runtime-26.08.2-debug \
  /nix/store/hg3f2i2gy30k0hl5ngndcwh4wf5i3mp8-merkuro-26.08.2-devtools \
  /nix/store/r0vh07wrav2nmlzzjih9w6njcnj60ds8-kdepim-runtime-26.08.2-devtools \
  /nix/store/qz3qrw6wd4bjq862zqfdfi9xqfhs9bq6-libetebase-0.5.8 \
  /nix/store/7rm3vgmrnjjan636msrl1xn96i24bam0-merkuro-26.08.2-dev
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- libetebase
- kdePackages.kdepim-runtime
- kdePackages.merkuro

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- libetebase
- kdePackages.kdepim-runtime
- kdePackages.merkuro

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
