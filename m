From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.stella: 0-unstable-2026-09-25 -> 0-unstable-2026-10-24
Date: Sat, 24 Oct 2026 23:23:14 +0000
Message-ID: <573458.c6390835408@nixpkgs.nixlore.dev>
In-Reply-To: <573458@nixpkgs.nixlore.dev>
References: <573458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573458#issuecomment-6390835408
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 573458`
Commit: [`28da7dcc5b80383fe4818750fab3e5e5e9a1a0e6`](https://github.com/NixOS/nixpkgs/commit/28da7dcc5b80383fe4818750fab3e5e5e9a1a0e6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/28da7dcc5b80383fe4818750fab3e5e5e9a1a0e6..pull/573458/head))
Merge: [`88a976050446a62ed4a8b4bb5d3f2a01565b0ee5`](https://github.com/NixOS/nixpkgs/commit/88a976050446a62ed4a8b4bb5d3f2a01565b0ee5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40138103310/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lbjlhw3gh482n0filav8lnpbbdbziz1f-retroarch-with-cores-1.22.2 \
  /nix/store/pnc3d282h8rx4rgfbxs10453czzlls28-libretro-stella-0-unstable-2026-10-24 \
  /nix/store/wrg1ccys7zzyinc67rrgycijgsmxaysb-retroarch-with-cores-1.22.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wwbc07dj539frckxihd0dfnz8mx49sl8-retroarch-with-cores-1.22.2 \
  /nix/store/5im2flf30spxn97wypg5bkf97crr0gmf-libretro-stella-0-unstable-2026-10-24 \
  /nix/store/hmzd9h3babn9yzvba129kk938fl7rm9p-retroarch-with-cores-1.22.2
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- libretro.stella
- retroarch-free
- retroarch-full

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- libretro.stella
- retroarch-free
- retroarch-full
