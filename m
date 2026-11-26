From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.plaid-python: 46.0.0 -> 47.0.0
Date: Thu, 26 Nov 2026 01:41:12 +0000
Message-ID: <593276.c7180023625@nixpkgs.nixlore.dev>
In-Reply-To: <593276@nixpkgs.nixlore.dev>
References: <593276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593276#issuecomment-7180023625
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593276`
Commit: [`7d7ff27deb1b1b0524e8f86ffa8f32411c3c0ec5`](https://github.com/NixOS/nixpkgs/commit/7d7ff27deb1b1b0524e8f86ffa8f32411c3c0ec5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7d7ff27deb1b1b0524e8f86ffa8f32411c3c0ec5..pull/593276/head))
Merge: [`723bb0fd7564bf7646d5846186f02f52998f883a`](https://github.com/NixOS/nixpkgs/commit/723bb0fd7564bf7646d5846186f02f52998f883a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45736966937/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xy975v99hfmk1z96p92mas66l9xwam9x-python3.14-plaid-python-47.0.0-dist \
  /nix/store/lyc8086pd0y2mh76cinjdqy4y2rjjv1v-python3.13-plaid-python-47.0.0 \
  /nix/store/m2670z9ygcrryzwks08xdnj6skxnn5d6-python3.14-plaid-python-47.0.0 \
  /nix/store/frricll0q8dz29h5d6b2pzyl8kpaixa0-python3.13-plaid-python-47.0.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b6s13ppyqsjmilkyyz9srb7884nn7f6p-python3.13-plaid-python-47.0.0 \
  /nix/store/zlj10k9swn6j7ad5kfyvxh3pccbdc3hh-python3.14-plaid-python-47.0.0-dist \
  /nix/store/54jrw08px7syi1bdqvnsfm0vlsd96v7k-python3.13-plaid-python-47.0.0-dist \
  /nix/store/mh9x7xqgxaifq4ks1c99d2acm1m8h0y7-python3.14-plaid-python-47.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5as7izv7rly56ircdja5286jcq1a72h4-python3.13-plaid-python-47.0.0-dist \
  /nix/store/ca9vxnabis9ak2148fl7zxc2vyid4i29-python3.13-plaid-python-47.0.0 \
  /nix/store/ga0faydhkawsf9dmh6lyfdd8117475d3-python3.14-plaid-python-47.0.0-dist \
  /nix/store/gr6zh2x4bwpycqyb7d6a5axc46hkhl14-python3.14-plaid-python-47.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.plaid-python
- python314Packages.plaid-python

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.plaid-python
- python314Packages.plaid-python

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.plaid-python
- python314Packages.plaid-python
