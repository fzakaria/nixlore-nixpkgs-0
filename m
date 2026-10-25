From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.libipld: 3.4.1 -> 3.5.0
Date: Sun, 25 Oct 2026 10:16:00 +0000
Message-ID: <577618.c6396391906@nixpkgs.nixlore.dev>
In-Reply-To: <577618@nixpkgs.nixlore.dev>
References: <577618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577618#issuecomment-6396391906
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 577618`
Commit: [`1e99b2c5b0f67f4493c76ae26b7f45ce73c6d135`](https://github.com/NixOS/nixpkgs/commit/1e99b2c5b0f67f4493c76ae26b7f45ce73c6d135) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1e99b2c5b0f67f4493c76ae26b7f45ce73c6d135..pull/577618/head))
Merge: [`7c7196034063189185f5dccd84274085f3e10fde`](https://github.com/NixOS/nixpkgs/commit/7c7196034063189185f5dccd84274085f3e10fde)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40183485843/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x2caps4fv5glp62l630ab9wb40c8lq4q-python3.14-libipld-3.5.0 \
  /nix/store/6gx8lkb5gcrq9f0fkqih96vmmrjnx2p3-python3.13-atproto-0.0.69-dist \
  /nix/store/9yfr8g67iilbi0xig8pk2qzqg5q8s5vg-python3.13-atproto-0.0.69 \
  /nix/store/kfklkqvymr2rfcl9d2mwpvz2myd0hs1p-python3.14-libipld-3.5.0-dist \
  /nix/store/9q6dl9fd83yqcx6594gpg71lr4rngfbg-python3.13-libipld-3.5.0-dist \
  /nix/store/9116lzkh6cvmlr4jg61w4r0x99c7gmkz-python3.14-atproto-0.0.69-dist \
  /nix/store/yc53l5ivcnrc5jwf189a8d06s1nski2v-python3.13-libipld-3.5.0 \
  /nix/store/xbdqbsdpdl26nl81r3q874l7446xmn64-python3.14-atproto-0.0.69
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/knpyv8z6z1758xsd3dnzcn4pzssd95da-python3.14-atproto-0.0.69-dist \
  /nix/store/ib78zw3r02ambk253m9pl69j1qj7ipdy-python3.14-libipld-3.5.0-dist \
  /nix/store/p9bkmxcpalvw4wmcvz0mlpslqfjdm41c-python3.14-libipld-3.5.0 \
  /nix/store/h98pf0laicxa0z0c4nz1wph0a7k92bnm-python3.13-atproto-0.0.69 \
  /nix/store/r908imkq396hkpxhvn9vcljmbrmpz9kz-python3.13-libipld-3.5.0 \
  /nix/store/vadwf76x208qdaxgdnmxrr92gr8nsmi8-python3.13-libipld-3.5.0-dist \
  /nix/store/x2gbchbx6v1mcy6rkz05z0wzs5njmdgj-python3.13-atproto-0.0.69-dist \
  /nix/store/02792zg7xch472svvz2hj6np8b4h1a7z-python3.14-atproto-0.0.69
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/shjn294wfanhbg9g3c7n3xa835laqgr0-python3.14-atproto-0.0.69-dist \
  /nix/store/viirvv3a0nb4s0fhcaz2vc675s9xh7xy-python3.14-libipld-3.5.0-dist \
  /nix/store/s8rk5lx60gnpxnwl7xiljndvas68ld2x-python3.14-atproto-0.0.69 \
  /nix/store/b51ixpgab6qw0jf5h6y4v5c9lyrdfv40-python3.14-libipld-3.5.0 \
  /nix/store/956jgg62brllpip9nyzf4fx7aglh4mqg-python3.13-libipld-3.5.0-dist \
  /nix/store/l7q1x2q6hjjh0mn5x5f649ddkv8xmr48-python3.13-atproto-0.0.69 \
  /nix/store/hshpn6kgaz4h9cg4r8zaayysnj6cb8ff-python3.13-libipld-3.5.0 \
  /nix/store/lws40ng7hkgh23ngyyf859jjzhc8qhh2-python3.13-atproto-0.0.69-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.libipld
- python313Packages.atproto
- python314Packages.atproto
- python314Packages.libipld

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.libipld
- python313Packages.atproto
- python314Packages.atproto
- python314Packages.libipld

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python313Packages.atproto
- python313Packages.libipld
- python314Packages.atproto
- python314Packages.libipld
