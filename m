From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xonsh: 0.24.2 -> 0.25.0
Date: Fri, 30 Oct 2026 05:45:57 +0000
Message-ID: <580562.c6515946624@nixpkgs.nixlore.dev>
In-Reply-To: <580562@nixpkgs.nixlore.dev>
References: <580562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580562#issuecomment-6515946624
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580562`
Commit: [`4d191f1cd06ff320b5ead1aa1a54a06289f9d98e`](https://github.com/NixOS/nixpkgs/commit/4d191f1cd06ff320b5ead1aa1a54a06289f9d98e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4d191f1cd06ff320b5ead1aa1a54a06289f9d98e..pull/580562/head))
Merge: [`8899d4eb8687d9a69ef3494d38a1b6488612cc55`](https://github.com/NixOS/nixpkgs/commit/8899d4eb8687d9a69ef3494d38a1b6488612cc55)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41009793232/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n77csbk6w4x7bbidbyq88sm0879k8m7x-python3.13-xonsh-0.25.0 \
  /nix/store/bglk5v7hgniby1nl8f9yz72mhg525k54-xonsh-0.25.0 \
  /nix/store/skmnzhp5k55m8h86d88p78fjhlrb21gr-python3.14-xonsh-0.25.0 \
  /nix/store/j7ksscn42p90x0la9fhw8jiqxsh8dbn2-python3.14-xonsh-0.25.0-dist \
  /nix/store/03040jjzrpbsirihnjaa6bpqdbah2jb4-python3.13-xonsh-0.25.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x7gaqkwsbznhyl0flq97cr4svrrx7mzc-python3.14-xonsh-0.25.0-dist \
  /nix/store/2296pyszsdhg60dkdfp58acwv8s7xpjh-python3.13-xonsh-0.25.0-dist \
  /nix/store/7pmm8igdlinn3bysyw1dk6z1f2jqbrk9-python3.13-xonsh-0.25.0 \
  /nix/store/326fswcffa2iwnxcdb5dr0nig8r8am8z-xonsh-0.25.0 \
  /nix/store/c7mnj38mr6zj3v6gb6ba86gzfrzs7knr-python3.14-xonsh-0.25.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.xonsh
- xonsh
- python313Packages.xonsh

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.xonsh
- xonsh
- python313Packages.xonsh

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- python313Packages.xonsh
- python314Packages.xonsh
- xonsh
