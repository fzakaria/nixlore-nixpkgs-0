From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python3-gnutls: 3.1.10 -> 3.1.14
Date: Sun, 25 Oct 2026 15:48:13 +0000
Message-ID: <517842.c6399734671@nixpkgs.nixlore.dev>
In-Reply-To: <517842@nixpkgs.nixlore.dev>
References: <517842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517842#issuecomment-6399734671
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 517842`
Commit: [`68e94a33d1482e8af7c39e3f059337634078afbe`](https://github.com/NixOS/nixpkgs/commit/68e94a33d1482e8af7c39e3f059337634078afbe) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/68e94a33d1482e8af7c39e3f059337634078afbe..pull/517842/head))
Merge: [`b497acc51080310e1719042eadbc9eb207ed5679`](https://github.com/NixOS/nixpkgs/commit/b497acc51080310e1719042eadbc9eb207ed5679)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40208369920/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1qzygg2wdjgivsnad2i2pb761qaz2qhq-python3.13-python3-gnutls-3.1.14-dist \
  /nix/store/kjcb7gb08dm493bwpllbkp99pggzv6b8-sylkserver-6.6.0 \
  /nix/store/67xcjbizvnbkmp7wi1zp68ll30r6p4by-python3.14-python3-gnutls-3.1.14-dist \
  /nix/store/bn022hr932cllamvhs0k48r8nmlc6gcn-sylkserver-6.6.0-dist \
  /nix/store/rdnrgn9i1nf5mmxznn34ykkvx98d47lh-blink-qt-7.1.3 \
  /nix/store/zyp6cysb3pzghx2bv3rnwxda2nj835c8-python3.13-python3-gnutls-3.1.14 \
  /nix/store/rqp6qk0qxmifqfm20bd3wvpbxwcg6jl1-python3.14-python3-gnutls-3.1.14 \
  /nix/store/83dx46dggb6zi6yv601k0hd1n34kdf97-blink-qt-7.1.3-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1q5scmqds3crzl48v2ky8dmvplxf58lw-python3.13-python3-gnutls-3.1.14-dist \
  /nix/store/p8lclw4kvv0zmwv0y9fzgwjl4qagniaj-sylkserver-6.6.0 \
  /nix/store/z32knpr9rixff48zy5l96nb97g0vdm87-sylkserver-6.6.0-dist \
  /nix/store/5b3q3xdy57v817jm1mlpv7vcgk7x88sk-python3.13-python3-gnutls-3.1.14 \
  /nix/store/y26psrgwqbgwvybdwi493a9w46xrhw5k-blink-qt-7.1.3 \
  /nix/store/4sxn9da57ngbbv6kgxg1vp70w55azn60-python3.14-python3-gnutls-3.1.14 \
  /nix/store/v1f83c1k43w9vz450zi1phvgiidv36i2-blink-qt-7.1.3-dist \
  /nix/store/m7vg5l5wqppr3d2p0qvv2gvvqi03dbr1-python3.14-python3-gnutls-3.1.14-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/83hj641wcjv8h6sis2cn6143v76my7nr-python3.13-python3-gnutls-3.1.14 \
  /nix/store/h9fd5pg9h86wfq6wwg0iv1zww93mayml-python3.13-python3-gnutls-3.1.14-dist \
  /nix/store/3hsnc6rslwjfclz8ny69h1kkrslw8fpw-python3.14-python3-gnutls-3.1.14 \
  /nix/store/7vq5a7cxfzr1qkhk99g8pdanirdf2f47-python3.14-python3-gnutls-3.1.14-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.python3-gnutls
- python314Packages.python3-gnutls
- blink-qt
- sylkserver

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python314Packages.python3-gnutls
- python313Packages.python3-gnutls
- blink-qt
- sylkserver

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.python3-gnutls
- python314Packages.python3-gnutls
