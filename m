From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.css-parser: 1.1.1 -> 1.1.2
Date: Thu, 26 Nov 2026 07:27:49 +0000
Message-ID: <592749.c7185484503@nixpkgs.nixlore.dev>
In-Reply-To: <592749@nixpkgs.nixlore.dev>
References: <592749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592749#issuecomment-7185484503
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592749`
Commit: [`5d8616563abb72eb2879e8439e9ab2da9500c611`](https://github.com/NixOS/nixpkgs/commit/5d8616563abb72eb2879e8439e9ab2da9500c611) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5d8616563abb72eb2879e8439e9ab2da9500c611..pull/592749/head))
Merge: [`9fdb5a6f0694e8d89dc42b6fccf93b9a3ec67450`](https://github.com/NixOS/nixpkgs/commit/9fdb5a6f0694e8d89dc42b6fccf93b9a3ec67450)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45754939094/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n25gjl9i2bb3cmxbhxm55h6hh47r032y-python3.13-css-parser-1.1.2 \
  /nix/store/rx4zc4kx61frl4wzj7ylp748521p1pzk-unbook-0.9.1 \
  /nix/store/wa4vd2l8kj6kv681r969mfhxajz1qisz-python3.13-css-parser-1.1.2-dist \
  /nix/store/jnavmbi0z4np0x482msy7wz7hyavgms7-python3.14-css-parser-1.1.2-dist \
  /nix/store/668hcfclvk2f0qhgjyjgcpy0ya9kj6bz-python3.14-css-parser-1.1.2 \
  /nix/store/qwignyixw7px0sylrhrzm6vx0dbdyfm6-convertx-0.20.0 \
  /nix/store/jbpwqqdqij4n4zf4xnggyksvvgbygxjp-calibre-9.17.0 \
  /nix/store/f8yy3fdfwrgblxpx4vg4srx6c5n22q9l-gajim-2.7.0-dist \
  /nix/store/8wlyx09g8p7b7dggsc0b9df5ykyyi6i0-calibre-9.17.0 \
  /nix/store/j2lf4jq1jnvgb37gnf8g0kib3h3psnfw-gajim-2.7.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p5dpf2ldk7kf252jgv81qji1zwa00mf8-convertx-0.20.0 \
  /nix/store/6ljy7m6vqqsdn032xcs4v0m34jqnk25y-python3.14-css-parser-1.1.2 \
  /nix/store/jyfgx7wv167lrrylmh795nb3br1lhhfj-calibre-9.17.0 \
  /nix/store/gjaf20k77mnvq9l5dljz2ysz5gqkga8p-python3.14-css-parser-1.1.2-dist \
  /nix/store/rbjmbgbgg458lsjq12q6hcrbf17ysicd-calibre-9.17.0 \
  /nix/store/723wimwgxn44dnkc6q5jdvkg4warzy92-gajim-2.7.0 \
  /nix/store/8s336an5g1yf78zmm3gkbdg4x5ypwsy6-gajim-2.7.0-dist \
  /nix/store/72401xp7ws97s6zbknrs1ill4inn71v4-python3.13-css-parser-1.1.2 \
  /nix/store/1inngzcyf963ajhdmynqnlhbf9mdx5si-python3.13-css-parser-1.1.2-dist \
  /nix/store/4aflcc6rvp581rjjfd3k6vcmkbqfs1bm-unbook-0.9.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vjd3b9nx2gvf3nxyfij2gbbx71ar7z96-python3.14-css-parser-1.1.2-dist \
  /nix/store/vzy1xxn6nplqxp5470i292nfvv1jw8ds-python3.14-css-parser-1.1.2 \
  /nix/store/sq489152d4ns4hikhqsg75s96ccxrq43-python3.13-css-parser-1.1.2-dist \
  /nix/store/p5ydg5yc0mdlb6khx7x9ss9fajmlq4y9-python3.13-css-parser-1.1.2
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- calibre-no-speech
- calibre
- python313Packages.css-parser
- python314Packages.css-parser
- unbook
- gajim
- convertx

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- calibre-no-speech
- calibre
- python313Packages.css-parser
- python314Packages.css-parser
- unbook
- gajim
- convertx

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.css-parser
- python314Packages.css-parser
