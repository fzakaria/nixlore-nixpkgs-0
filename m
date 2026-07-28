From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx5-with-addons: avoid empty path segment in `LD_LIBRARY_PATH`
Date: Tue, 28 Jul 2026 23:31:30 +0000
Message-ID: <545592.c5110877537@nixpkgs.nixlore.dev>
In-Reply-To: <545592@nixpkgs.nixlore.dev>
References: <545592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545592#issuecomment-5110877537
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d38b08f`](https://github.com/Defelo/nixpkgs-review-gha/commit/d38b08f110875ab5d71a2c3f9f316e7c28d16c40))

Command: `nixpkgs-review pr 545592`
Commit: [`9068a0d3cd27e33fc0eb805e08af13d3baf3a3ac`](https://github.com/NixOS/nixpkgs/commit/9068a0d3cd27e33fc0eb805e08af13d3baf3a3ac) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9068a0d3cd27e33fc0eb805e08af13d3baf3a3ac..pull/545592/head))
Merge: [`bac94135a8445f326a6794bfeb0c9e7b860b8e83`](https://github.com/NixOS/nixpkgs/commit/bac94135a8445f326a6794bfeb0c9e7b860b8e83)

Logs: https://github.com/Vonfry/nixpkgs-review-gha/actions/runs/30408106508/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vonfry-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vonfry-nixpkgs-review.cachix.org-1:uFeNq5O9aboWs5/u62APA8ODSuYMUiUFI8iAzh2wYjs=
  ' \
  /nix/store/rb75nrs2wgkpixpc8yy6kd6jg0vk4s7x-fcitx5-with-addons-5.1.21
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vonfry-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vonfry-nixpkgs-review.cachix.org-1:uFeNq5O9aboWs5/u62APA8ODSuYMUiUFI8iAzh2wYjs=
  ' \
  /nix/store/rz05p23rcisqh4w84vjlnic63k6jpx4q-fcitx5-with-addons-5.1.21
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kdePackages.fcitx5-with-addons (qt6Packages.fcitx5-with-addons)

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kdePackages.fcitx5-with-addons (qt6Packages.fcitx5-with-addons)
