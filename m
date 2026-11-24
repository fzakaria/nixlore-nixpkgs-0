From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyprecice: 3.4.0 -> 3.5.0
Date: Tue, 24 Nov 2026 06:53:26 +0000
Message-ID: <592104.c7124395533@nixpkgs.nixlore.dev>
In-Reply-To: <592104@nixpkgs.nixlore.dev>
References: <592104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592104#issuecomment-7124395533
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592104`
Commit: [`c637f5086f050268156308a8a5932f39a80896d9`](https://github.com/NixOS/nixpkgs/commit/c637f5086f050268156308a8a5932f39a80896d9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c637f5086f050268156308a8a5932f39a80896d9..pull/592104/head))
Merge: [`79977948cf26776282e7901d5d201022e8c7f420`](https://github.com/NixOS/nixpkgs/commit/79977948cf26776282e7901d5d201022e8c7f420)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45341760637/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nnlkaa91gm7kifap2frqip5s0gvy1475-python3.13-pyprecice-3.5.0 \
  /nix/store/yiswj4sw5bpbkrd3c5r9lasmg4y31x4z-python3.14-pyprecice-3.5.0-dist \
  /nix/store/nmlam67igihqip2zw86fk9g1njpmd6fc-python3.14-pyprecice-3.5.0 \
  /nix/store/f8pp9v8bgwazbn6la0ygkmrml1z2g792-python3.13-pyprecice-3.5.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fc9r9xa90v2isgdkh0v4j58qpb9a2k1b-python3.13-pyprecice-3.5.0-dist \
  /nix/store/c33vldvjsnc1ilh2hrsc65lmll31pbvk-python3.14-pyprecice-3.5.0-dist \
  /nix/store/grcw9jhs5xmqbrprlp3lq07gdxyc6ivp-python3.14-pyprecice-3.5.0 \
  /nix/store/nwxcgssz2fn59gpghrnijs9kxx9l4wif-python3.13-pyprecice-3.5.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5l8lsihkkz330cn21z7k41mhsx6dwgqv-python3.13-pyprecice-3.5.0 \
  /nix/store/mcnv1bg5l02q962y8ikn3w8jjba90qzl-python3.13-pyprecice-3.5.0-dist \
  /nix/store/4skmy280dacp46a0bd8s9pn6x3gxjwnb-python3.14-pyprecice-3.5.0 \
  /nix/store/3ygl92z246ls11km637d9riw151ik4nv-python3.14-pyprecice-3.5.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.pyprecice
- python313Packages.pyprecice

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.pyprecice
- python314Packages.pyprecice

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.pyprecice
- python314Packages.pyprecice
