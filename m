From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtorrent: 0.16.28 -> 0.16.29
Date: Sun, 29 Nov 2026 06:07:58 +0000
Message-ID: <594847.c7251667570@nixpkgs.nixlore.dev>
In-Reply-To: <594847@nixpkgs.nixlore.dev>
References: <594847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594847#issuecomment-7251667570
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594847`
Commit: [`ab60487f85f95244b099e4229d12983041a0f5d8`](https://github.com/NixOS/nixpkgs/commit/ab60487f85f95244b099e4229d12983041a0f5d8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ab60487f85f95244b099e4229d12983041a0f5d8..pull/594847/head))
Merge: [`9f37833b82e61b2fd01235181002089f94ccc15f`](https://github.com/NixOS/nixpkgs/commit/9f37833b82e61b2fd01235181002089f94ccc15f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46231021659/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nr0w6ml2bw858nwwgiimpa57ywi956wy-libtorrent-rakshasa-0.16.29 \
  /nix/store/z0fzlqwksad0s4fnh3rhhyk7fc07bxpq-rtorrent-0.16.29 \
  /nix/store/r3wrqy5bv11jxvjncz3s50gpsk1qci9m-rtorrent-0.16.29-man
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rbx9dswgkw40gksx3iqqnhw5mjrg7kyx-rtorrent-0.16.29 \
  /nix/store/6pyb1dmpahw9wd6hhb75khk520kdl2gg-libtorrent-rakshasa-0.16.29 \
  /nix/store/81ijaj3k5hzp4nsiz23n5vrm9a5kvb3j-rtorrent-0.16.29-man
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xsz8apqg8vyr46jifbnqspk1782kxpmj-rtorrent-0.16.29 \
  /nix/store/d9gd2a0wam2iasdm9h0x3pfzaqj8q9yn-rtorrent-0.16.29-man \
  /nix/store/hyx2m2jl9lndkw21h2gg7yxai27319l4-libtorrent-rakshasa-0.16.29
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- libtorrent-rakshasa
- rtorrent

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- libtorrent-rakshasa
- rtorrent

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- libtorrent-rakshasa
- rtorrent
