From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chirpstack-rest-api: 4.19.0 -> 4.20.2
Date: Tue, 03 Nov 2026 08:02:38 +0000
Message-ID: <581871.c6598470554@nixpkgs.nixlore.dev>
In-Reply-To: <581871@nixpkgs.nixlore.dev>
References: <581871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581871#issuecomment-6598470554
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581871`
Commit: [`3af98f2d84fcf005923c58bf4509679ba9ad4ce9`](https://github.com/NixOS/nixpkgs/commit/3af98f2d84fcf005923c58bf4509679ba9ad4ce9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3af98f2d84fcf005923c58bf4509679ba9ad4ce9..pull/581871/head))
Merge: [`728dd1ad560540f8ba1058a02dbb371fa51be56d`](https://github.com/NixOS/nixpkgs/commit/728dd1ad560540f8ba1058a02dbb371fa51be56d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41598105495/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5c9ygccibcdhg9jdil12hx90l80g6922-chirpstack-rest-api-4.20.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kzpw2jcdwaqgwzy6hw943z82qpllkq99-chirpstack-rest-api-4.20.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lrjjhqifmyvky65jqwhdc7whpr8ajsad-chirpstack-rest-api-4.20.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- chirpstack-rest-api

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- chirpstack-rest-api

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- chirpstack-rest-api
