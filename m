From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mudlet: 4.22.0 -> 5.1.0
Date: Wed, 04 Nov 2026 08:46:14 +0000
Message-ID: <557802.c6626602179@nixpkgs.nixlore.dev>
In-Reply-To: <557802@nixpkgs.nixlore.dev>
References: <557802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557802#issuecomment-6626602179
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 557802`
Commit: [`66357d575d1cdd6d7711b4a16b64724c63cac331`](https://github.com/NixOS/nixpkgs/commit/66357d575d1cdd6d7711b4a16b64724c63cac331) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/66357d575d1cdd6d7711b4a16b64724c63cac331..pull/557802/head))
Merge: [`9b2ed873630fea9c7fa7e8b12c7f14ac93550f42`](https://github.com/NixOS/nixpkgs/commit/9b2ed873630fea9c7fa7e8b12c7f14ac93550f42)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41799066979/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ipgac9xnxg1i5v85la722szmgykfkfv2-mudlet-5.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z31p64nshbdzbbw0xf0q4bxwfk6k7lxk-mudlet-5.1.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yr9c915i8xzbs96kbmrfcp83v2d5yp72-mudlet-5.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mudlet

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mudlet

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mudlet
