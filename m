From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.dolphin: 0-unstable-2026-09-19 -> 0-unstable-2026-10-11
Date: Thu, 22 Oct 2026 07:43:34 +0000
Message-ID: <568682.c6335517428@nixpkgs.nixlore.dev>
In-Reply-To: <568682@nixpkgs.nixlore.dev>
References: <568682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568682#issuecomment-6335517428
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 568682`
Commit: [`86f2cec98934fb33ce85230c34538e5fdfca9273`](https://github.com/NixOS/nixpkgs/commit/86f2cec98934fb33ce85230c34538e5fdfca9273) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/86f2cec98934fb33ce85230c34538e5fdfca9273..pull/568682/head))
Merge: [`4f720e97d04541614de3a9866262378502831147`](https://github.com/NixOS/nixpkgs/commit/4f720e97d04541614de3a9866262378502831147)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39640576812/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pbjdp8nzykgqka6ra2xqw5ka86km9j1k-retroarch-with-cores-1.22.2 \
  /nix/store/iwxlm8vys16na27qh323a7xvv42hjm3z-retroarch-with-cores-1.22.2 \
  /nix/store/8hvs5fbkl7c9r5zlkpm1zsqnmvfbak1a-libretro-dolphin-0-unstable-2026-10-11
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xqak8r3i1bz0f6hy52azbckfq8mq3rnm-retroarch-with-cores-1.22.2 \
  /nix/store/x9dcdgpqf5l4mvlkxnkb1z7hx9bfpp1w-retroarch-with-cores-1.22.2 \
  /nix/store/0fvdvblqpxx0hhpic8zkjr5sp5mbvx8s-libretro-dolphin-0-unstable-2026-10-11
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- libretro.dolphin
- retroarch-free
- retroarch-full

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- libretro.dolphin
- retroarch-free
- retroarch-full

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
