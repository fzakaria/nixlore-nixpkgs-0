From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libunibreak: 7.0 -> 8_0_1
Date: Thu, 22 Oct 2026 17:49:43 +0000
Message-ID: <563533.c6347429436@nixpkgs.nixlore.dev>
In-Reply-To: <563533@nixpkgs.nixlore.dev>
References: <563533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563533#issuecomment-6347429436
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 563533`
Commit: [`92b8c852f7a0ee41219acd6e9b28cbb471627a55`](https://github.com/NixOS/nixpkgs/commit/92b8c852f7a0ee41219acd6e9b28cbb471627a55) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/92b8c852f7a0ee41219acd6e9b28cbb471627a55..pull/563533/head))
Merge: [`9cb7c8f99c6f9340858a5a1bfddbced1c7fb5840`](https://github.com/NixOS/nixpkgs/commit/9cb7c8f99c6f9340858a5a1bfddbced1c7fb5840)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39814383669/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f2qcvqvxj145vdp7smajz5l6g6lxwsyr-krita-6.0.4.1 \
  /nix/store/n754hhwhwgrm536780rj2qikaiz976k8-taisei-1.4.6 \
  /nix/store/0vvasb8nyisgavkh9r4cz7af27bksij1-krita-plugin-gmic-3.7.4.1 \
  /nix/store/flswz1a7pabxip3chmqdhdjbdkqgdbpj-libunibreak-8_0 \
  /nix/store/xfivlnlzklyfc8mfbyrlm6nw0dqqf349-krita-unwrapped-6.0.4.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4irpdvpbn3mhfb3bllak1v220424j2pi-libunibreak-8_0 \
  /nix/store/ayd6y28g16hp5fcp0cv1lgikivndyf55-krita-unwrapped-6.0.4.1 \
  /nix/store/ibb6a8vw45diqg9i4aca4qbmm45ihsnc-krita-plugin-gmic-3.7.4.1 \
  /nix/store/sxixn5wpgizx096n95wcibnzr3sgi5kk-krita-6.0.4.1 \
  /nix/store/qvdzg2ar5whdr6g7sa77pa6w01k9iv16-taisei-1.4.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v9m08zby34x64xb3ay692aqz54b36l26-libunibreak-8_0 \
  /nix/store/q5vjd1x48j5l2wvcq7lnlhd3i6z3gic6-taisei-1.4.6
```
---
### `x86_64-linux`

  :x: 3 packages failed to build:

- coolreader
- crengine-ng
- naev

  :white_check_mark: 5 packages built:

- krita-unwrapped
- libunibreak
- krita-plugin-gmic
- krita
- taisei

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- crengine-ng
- coolreader
- naev

  :white_check_mark: 5 packages built:

- krita-unwrapped
- libunibreak
- krita-plugin-gmic
- krita
- taisei

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- crengine-ng

  :white_check_mark: 2 packages built:

- libunibreak
- taisei
