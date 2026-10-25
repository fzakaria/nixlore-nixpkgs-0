From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.indexed-zstd: 1.7.1 -> 1.7.2
Date: Sun, 25 Oct 2026 00:27:50 +0000
Message-ID: <576920.c6391413538@nixpkgs.nixlore.dev>
In-Reply-To: <576920@nixpkgs.nixlore.dev>
References: <576920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576920#issuecomment-6391413538
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 576920`
Commit: [`35221b36753381af97b90cccbc58389c6582799b`](https://github.com/NixOS/nixpkgs/commit/35221b36753381af97b90cccbc58389c6582799b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/35221b36753381af97b90cccbc58389c6582799b..pull/576920/head))
Merge: [`8a58e852324ec457cc9f46959324e6b0bb006db8`](https://github.com/NixOS/nixpkgs/commit/8a58e852324ec457cc9f46959324e6b0bb006db8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40146283992/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5srg922zamw69kmhwbk2gj77n561rvyb-python3.13-indexed_zstd-1.7.2 \
  /nix/store/h1rikgk5p1r8a4rpaj5ybv0ww0vnw0il-python3.13-indexed_zstd-1.7.2-dist \
  /nix/store/54x8mjbz28hphy071nmpkh7xbrask68s-python3.14-indexed_zstd-1.7.2 \
  /nix/store/p21jqak2n5bxn0z8nbiybgzkmq54yyrg-python3.14-indexed_zstd-1.7.2-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5c2admc307wzwr70p3jkkcp62kdwiwk1-python3.14-indexed_zstd-1.7.2 \
  /nix/store/rpabcbd42di6jj86lwzfk5ahr1zrhr7h-python3.13-indexed_zstd-1.7.2 \
  /nix/store/cfl3mp1jsgcnwfmr8dj0qrzzhmnjjyfi-python3.13-indexed_zstd-1.7.2-dist \
  /nix/store/6532xfflb2xzmr9lmxxgar16k9xl7ygz-python3.14-indexed_zstd-1.7.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f2z79wawic64ikm6z9qba65pc7wlgj38-python3.14-indexed_zstd-1.7.2 \
  /nix/store/xxrp98v0vr1q38vw2i2dnjj2ycfbca3m-python3.14-indexed_zstd-1.7.2-dist \
  /nix/store/wch93ghzfxivxi8plg3a6sjs1j0xjapa-python3.13-indexed_zstd-1.7.2 \
  /nix/store/m78r1f32wl0mcsjra0iid2ix4a8mclmp-python3.13-indexed_zstd-1.7.2-dist
```
---
### `x86_64-linux`

  :x: 5 packages failed to build:

- python313Packages.ratarmountcore
- python313Packages.ratarmount
- python314Packages.ratarmount
- python314Packages.ratarmountcore
- ratarmount

  :white_check_mark: 2 packages built:

- python313Packages.indexed-zstd
- python314Packages.indexed-zstd

---
### `aarch64-linux`

  :x: 5 packages failed to build:

- python314Packages.ratarmount
- python314Packages.ratarmountcore
- ratarmount
- python313Packages.ratarmount
- python313Packages.ratarmountcore

  :white_check_mark: 2 packages built:

- python313Packages.indexed-zstd
- python314Packages.indexed-zstd

---
### `aarch64-darwin` (sandbox = true)

  :x: 5 packages failed to build:

- python313Packages.ratarmount
- python313Packages.ratarmountcore
- python314Packages.ratarmount
- python314Packages.ratarmountcore
- ratarmount

  :white_check_mark: 2 packages built:

- python313Packages.indexed-zstd
- python314Packages.indexed-zstd
