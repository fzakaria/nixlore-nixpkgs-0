From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ansible-navigator: 26.9.0 -> 26.10.0
Date: Sun, 25 Oct 2026 00:17:40 +0000
Message-ID: <577253.c6391318928@nixpkgs.nixlore.dev>
In-Reply-To: <577253@nixpkgs.nixlore.dev>
References: <577253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577253#issuecomment-6391318928
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 577253`
Commit: [`37ef38e73985d8280f1b097d6509de01bca86267`](https://github.com/NixOS/nixpkgs/commit/37ef38e73985d8280f1b097d6509de01bca86267) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/37ef38e73985d8280f1b097d6509de01bca86267..pull/577253/head))
Merge: [`931ae4917b52d5079fef937de2945565ff0bfb2e`](https://github.com/NixOS/nixpkgs/commit/931ae4917b52d5079fef937de2945565ff0bfb2e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40145811923/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3nnd81lkxc2wrx30bfmvnlz2yilm7nv0-ansible-navigator-26.10.0-dist \
  /nix/store/qjc836mmk7bkj34h3rkj0c31dhzi1mqm-ansible-navigator-26.10.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rbj03qhsv2b5zqqknzygwxwxggf5a07k-ansible-navigator-26.10.0-dist \
  /nix/store/v4is8bj330b7j3jhyan99h0i0gpl443g-ansible-navigator-26.10.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dknvfv3i6l4cj2ixyivl061w5jy3zr1h-ansible-navigator-26.10.0 \
  /nix/store/4rxdv426298w5balhq5vi3svrr7fwidi-ansible-navigator-26.10.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ansible-navigator

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ansible-navigator

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ansible-navigator
