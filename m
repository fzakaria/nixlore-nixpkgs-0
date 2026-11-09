From: "MCSeekeri" <MCSeekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sniffnet: use system aws-lc
Date: Mon, 09 Nov 2026 08:39:17 +0000
Message-ID: <585310.c6735775032@nixpkgs.nixlore.dev>
In-Reply-To: <585310@nixpkgs.nixlore.dev>
References: <585310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585310#issuecomment-6735775032
X-GitHub-Login: MCSeekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 585310`
Commit: [`ef962988a6c811b491177daeb5c05e7518d34f1f`](https://github.com/NixOS/nixpkgs/commit/ef962988a6c811b491177daeb5c05e7518d34f1f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ef962988a6c811b491177daeb5c05e7518d34f1f..pull/585310/head))
Merge: [`0a7019fbbcfb56cc8308f2b21ecfbc37d5b49d1b`](https://github.com/NixOS/nixpkgs/commit/0a7019fbbcfb56cc8308f2b21ecfbc37d5b49d1b)

Logs: https://github.com/MCSeekeri/nixpkgs-review-gha/actions/runs/42583979406/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://naomi.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    naomi.cachix.org-1:hxey2ZitN/9pXiP9hPiZfCI+jzd4jJiaTzJQZIfaj9o=
  ' \
  /nix/store/cj1l5n4q4vww0vmklkj7yai2z46jjskl-sniffnet-1.5.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://naomi.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    naomi.cachix.org-1:hxey2ZitN/9pXiP9hPiZfCI+jzd4jJiaTzJQZIfaj9o=
  ' \
  /nix/store/w304q4l1rjzgbbjjf8wcqz6jd3x8117l-sniffnet-1.5.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://naomi.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    naomi.cachix.org-1:hxey2ZitN/9pXiP9hPiZfCI+jzd4jJiaTzJQZIfaj9o=
  ' \
  /nix/store/xsxqcq75z5cfj390bl4450hwd5c80r3r-sniffnet-1.5.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sniffnet

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sniffnet

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- sniffnet
