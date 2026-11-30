From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.mame2003: 0-unstable-2026-11-17 -> 0-unstable-2026-11-22
Date: Mon, 30 Nov 2026 09:37:04 +0000
Message-ID: <595388.c7274453524@nixpkgs.nixlore.dev>
In-Reply-To: <595388@nixpkgs.nixlore.dev>
References: <595388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595388#issuecomment-7274453524
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595388`
Commit: [`6cd45fb4220a00f828fffe5bbe9b9cc203e847fc`](https://github.com/NixOS/nixpkgs/commit/6cd45fb4220a00f828fffe5bbe9b9cc203e847fc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6cd45fb4220a00f828fffe5bbe9b9cc203e847fc..pull/595388/head))
Merge: [`84f86e78a02687c1aa947141ba9ecfd3f698f732`](https://github.com/NixOS/nixpkgs/commit/84f86e78a02687c1aa947141ba9ecfd3f698f732)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46385090868/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mrk29ccvxasw6jmddwlsdbcqzz80m0mc-retroarch-with-cores-1.22.2 \
  /nix/store/qw0ghv3i8yn9nrcapmjnkccsk26nc6bn-libretro-mame2003-0-unstable-2026-11-22
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zn6r5zzaz15z10mc55f56xaly0gk490q-libretro-mame2003-0-unstable-2026-11-22 \
  /nix/store/5di8wh6qdyz9y1wx1azic43rwqmb4v6q-retroarch-with-cores-1.22.2
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- libretro.mame2003
- retroarch-full

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- libretro.mame2003
- retroarch-full
