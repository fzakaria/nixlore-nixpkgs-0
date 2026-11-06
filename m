From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: 26.09.3 -> 26.09.4
Date: Fri, 06 Nov 2026 02:20:29 +0000
Message-ID: <583606.c6675114749@nixpkgs.nixlore.dev>
In-Reply-To: <583606@nixpkgs.nixlore.dev>
References: <583606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583606#issuecomment-6675114749
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583606`
Commit: [`98dad606a7668f9a7bdc08aecb7dd19241ecb954`](https://github.com/NixOS/nixpkgs/commit/98dad606a7668f9a7bdc08aecb7dd19241ecb954) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/98dad606a7668f9a7bdc08aecb7dd19241ecb954..pull/583606/head))
Merge: [`b46e4ba3aef91b49eff65ca5a5ee024f796f9539`](https://github.com/NixOS/nixpkgs/commit/b46e4ba3aef91b49eff65ca5a5ee024f796f9539)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42145457269/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/956ngllpg61m5wzksmiqygpakil04jkb-anki-26.09.4-doc \
  /nix/store/kfnwdl07wgviic3jhi77zhbyv6za3qv0-anki-26.09.4-lib \
  /nix/store/ys20gl7kp5p22g8l0i897c049qicxndg-anki-sync-server-26.09.4 \
  /nix/store/gwzjqz1a0m02f1vyw5cpsvqrbn051xjl-ki-ng-0.0.20a \
  /nix/store/s6fwnnqvrcr1rv55nfm44gqnmcxd959w-ki-ng-0.0.20a-dist \
  /nix/store/10yph2mgz5c2c33cymvandhv6kpy8qdv-mnemosyne-2.10.1 \
  /nix/store/nbcfnh553z080ygkx0n9b7rirqiscpnw-mnemosyne-2.10.1-dist \
  /nix/store/lgvbybg02xa34qx812knd48r9qgc1n49-anki-26.09.4 \
  /nix/store/v3xhrh8arz4lbi3sfim49xxrbrc32dzk-anki-26.09.4-man
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jm6z7ns08v5scfh550xf1d7pp9vwjs87-ki-ng-0.0.20a \
  /nix/store/6xl0dmwj1bviph1m6samgs52ylbhc5f4-mnemosyne-2.10.1-dist \
  /nix/store/6n1b3qn06s6b2wc549c0vjr2p1d2lk2k-anki-26.09.4 \
  /nix/store/fihj3ypm418nami5cj1zxz9g9jcc479k-anki-sync-server-26.09.4 \
  /nix/store/c7ipvz3cp96pk0g0apa4d3wibamw997v-anki-26.09.4-lib \
  /nix/store/rhyahwa6yckcnsc2aj43xqv81nkd088k-mnemosyne-2.10.1 \
  /nix/store/1cn8km4j53rawybkw14ggrvcwrl0ah1x-anki-26.09.4-man \
  /nix/store/i3qf8ba0lw55l00li4wv8lgzi9lgs8a6-anki-26.09.4-doc \
  /nix/store/11xn7b9yasm6sv25fhr550a3mgv9lai4-ki-ng-0.0.20a-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- anki-sync-server
- anki
- ki-ng
- mnemosyne

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- anki-sync-server
- anki
- mnemosyne
- ki-ng

---
### `aarch64-darwin` (sandbox = true)

  :x: 6 packages failed to build:

- anki
- anki-sync-server
- ki-ng
- mnemosyne
- python313Packages.anki-mac-helper
- python314Packages.anki-mac-helper
