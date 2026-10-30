From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack: 4.51.180 -> 4.53.287
Date: Fri, 30 Oct 2026 20:15:48 +0000
Message-ID: <557737.c6532580117@nixpkgs.nixlore.dev>
In-Reply-To: <557737@nixpkgs.nixlore.dev>
References: <557737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557737#issuecomment-6532580117
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 557737`
Commit: [`f22fd25a8e498fcc67bf9558b602315176fa54be`](https://github.com/NixOS/nixpkgs/commit/f22fd25a8e498fcc67bf9558b602315176fa54be) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f22fd25a8e498fcc67bf9558b602315176fa54be..pull/557737/head))
Merge: [`2463746a10d75852e3dbc84c3d55543bd5a322a5`](https://github.com/NixOS/nixpkgs/commit/2463746a10d75852e3dbc84c3d55543bd5a322a5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41121230703/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m2n2173l6v794lhpai7d6yncvl763qsd-slack-4.52.182
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3v500r5zr8cgqzz1vs897pjip86q4w53-slack-4.52.182
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- slack

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- slack
