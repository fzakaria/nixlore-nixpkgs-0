From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidy-jellyfin: 1.0.6 -> 1.1.0
Date: Thu, 22 Oct 2026 11:26:55 +0000
Message-ID: <565138.c6339600568@nixpkgs.nixlore.dev>
In-Reply-To: <565138@nixpkgs.nixlore.dev>
References: <565138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565138#issuecomment-6339600568
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 565138`
Commit: [`52e8f5b0e2db3dbb973d28f30eff00c3abad8c0a`](https://github.com/NixOS/nixpkgs/commit/52e8f5b0e2db3dbb973d28f30eff00c3abad8c0a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/52e8f5b0e2db3dbb973d28f30eff00c3abad8c0a..pull/565138/head))
Merge: [`0efc612682121bbb1ff6648b0a0e9dd3fe0bec8c`](https://github.com/NixOS/nixpkgs/commit/0efc612682121bbb1ff6648b0a0e9dd3fe0bec8c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39769570349/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q9sg7rx907idji3hbf3nd518ycjxyvw7-mopidy-jellyfin-1.1.0-dist \
  /nix/store/2z56pa940aj6ac1b4dqsw9z7qsk616m5-mopidy-jellyfin-1.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pnhv386z44qj1jb08505rhw1i0w3rzlz-mopidy-jellyfin-1.1.0 \
  /nix/store/lzlsnibina7x1s99rdrhwwl4wr9pwr8y-mopidy-jellyfin-1.1.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bhzv7dy37xr44bvadc1md1d9c7ph5rax-mopidy-jellyfin-1.1.0 \
  /nix/store/4y31hi8ddv4sr6ah2m5rswbfflf68qsb-mopidy-jellyfin-1.1.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mopidy-jellyfin (mopidyPackages.mopidy-jellyfin)

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mopidy-jellyfin (mopidyPackages.mopidy-jellyfin)

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mopidy-jellyfin (mopidyPackages.mopidy-jellyfin)
