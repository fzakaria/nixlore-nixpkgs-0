From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dleyna: 0.8.3 -> 0.8.5
Date: Sun, 25 Oct 2026 12:48:46 +0000
Message-ID: <534430.c6397840237@nixpkgs.nixlore.dev>
In-Reply-To: <534430@nixpkgs.nixlore.dev>
References: <534430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534430#issuecomment-6397840237
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 534430`
Commit: [`9ddc596edb9bee49f41269f36556d2cc11bb8c2e`](https://github.com/NixOS/nixpkgs/commit/9ddc596edb9bee49f41269f36556d2cc11bb8c2e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9ddc596edb9bee49f41269f36556d2cc11bb8c2e..pull/534430/head))
Merge: [`e0b6e668ca65a80b1e1f4fb6f7cb72fd2d86024d`](https://github.com/NixOS/nixpkgs/commit/e0b6e668ca65a80b1e1f4fb6f7cb72fd2d86024d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40194310949/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rv3vjrjyvmq9769n8c6gn61sj0kxwnqm-cheese-44.1-man \
  /nix/store/5shf8gamalw8mxa165ypfbav7r0kgwh6-cheese-44.1-devdoc \
  /nix/store/02d8nvrgkvpphr5k1b2vhm6v92f2xdxi-dleyna-0.8.5-dev \
  /nix/store/5avwknkym01gwfqmvka1afs7jmb0crqv-dleyna-0.8.5 \
  /nix/store/dkf8hkslx0iimx8w0qib2ifdm17fg95x-gnome-music-50.0 \
  /nix/store/nkqnpviih3wb1x6kw8dw91xc0pbqg6k9-grilo-plugins-0.3.18 \
  /nix/store/i8cbvmjv3wh7jq4xyhgm2kgd8sq4ic55-totem-43.2 \
  /nix/store/ik9wmgh92z0f5na0c2rc7gj6fachk9m2-cheese-44.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5f1f1xazgxajl0manh434k2swfll4pkl-dleyna-0.8.5 \
  /nix/store/v47br9x93vzv6d4akpdj5bsx2jzb2bjj-gnome-music-50.0 \
  /nix/store/s2mm97ka9i0bwscbcrdzpyphg2i73qab-cheese-44.1-devdoc \
  /nix/store/1pzihfc7p24sabpcbph4rkind3sjvq08-cheese-44.1 \
  /nix/store/s6jyy5z1b8f8w4x3nsql5g4wyr489y5q-totem-43.2 \
  /nix/store/aknl2igv81wggjpn3569ww9y69ag8f6n-grilo-plugins-0.3.18 \
  /nix/store/wgg4kp67vgkxqrlz96ybhkfii2cxcsgq-dleyna-0.8.5-dev \
  /nix/store/qh0ib7z8q48q07qi7qh8wd5dh1bnqxx6-cheese-44.1-man
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- dleyna
- grilo-plugins
- totem
- gnome-music
- cheese

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- dleyna
- grilo-plugins
- totem
- cheese
- gnome-music

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- dleyna
