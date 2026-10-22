From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.prboom: 0-unstable-2026-09-28 -> 0-unstable-2026-10-18
Date: Thu, 22 Oct 2026 10:39:16 +0000
Message-ID: <572529.c6338741279@nixpkgs.nixlore.dev>
In-Reply-To: <572529@nixpkgs.nixlore.dev>
References: <572529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572529#issuecomment-6338741279
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 572529`
Commit: [`bb205362de2606ba4465f5f6a14b319093b21a7d`](https://github.com/NixOS/nixpkgs/commit/bb205362de2606ba4465f5f6a14b319093b21a7d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bb205362de2606ba4465f5f6a14b319093b21a7d..pull/572529/head))
Merge: [`4981c1dc3ed4e4df35de1b200504a214a83501db`](https://github.com/NixOS/nixpkgs/commit/4981c1dc3ed4e4df35de1b200504a214a83501db)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39738961012/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d7a6f94swnm7p6ns7qk5sv5430c3gfva-retroarch-with-cores-1.22.2 \
  /nix/store/df2h7xf20prd62lyzr6yg7k2lk98svsn-libretro-prboom-0-unstable-2026-10-18 \
  /nix/store/mxyxzlaczx0z5vb6l82rschm8hsiplqp-retroarch-with-cores-1.22.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zn7rpzmybhdkkp6i7021haqb5rgnywp2-retroarch-with-cores-1.22.2 \
  /nix/store/dykwzlvafs58ay2q0df0317hmi6nd17x-retroarch-with-cores-1.22.2 \
  /nix/store/j6mln6s1855b51sdk0l99y61lzyq8b4m-libretro-prboom-0-unstable-2026-10-18
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- libretro.prboom
- retroarch-free
- retroarch-full

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- libretro.prboom
- retroarch-free
- retroarch-full

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
