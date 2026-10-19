From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-poi: 0.18.4 -> 0.18.5
Date: Mon, 19 Oct 2026 11:40:38 +0000
Message-ID: <575626.c6266355463@nixpkgs.nixlore.dev>
In-Reply-To: <575626@nixpkgs.nixlore.dev>
References: <575626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575626#issuecomment-6266355463
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575626`
Commit: [`f4ef18dee6e057ae53fbeae34f776c4320941319`](https://github.com/NixOS/nixpkgs/commit/f4ef18dee6e057ae53fbeae34f776c4320941319) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f4ef18dee6e057ae53fbeae34f776c4320941319..pull/575626/head))
Merge: [`ea6153c780c97a425f80f6f785a1e4b43863a0f8`](https://github.com/NixOS/nixpkgs/commit/ea6153c780c97a425f80f6f785a1e4b43863a0f8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39245756556/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d1j96pywyxymib2rjqva4bbmzsd69h0i-gh-poi-0.18.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3sqk988sryqshxwf7bcpbpnr0qn0hgam-gh-poi-0.18.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dc60v1zjk5h5v8n5gc6yswx40xpgghrj-gh-poi-0.18.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gh-poi

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gh-poi

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gh-poi
