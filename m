From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdrangel: 7.27.2 -> 8.1.0
Date: Thu, 12 Nov 2026 14:22:42 +0000
Message-ID: <587184.c6826212544@nixpkgs.nixlore.dev>
In-Reply-To: <587184@nixpkgs.nixlore.dev>
References: <587184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587184#issuecomment-6826212544
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 587184`
Commit: [`bd3a0d94c39bfa44c22fe2ff28b0da59cecfce9d`](https://github.com/NixOS/nixpkgs/commit/bd3a0d94c39bfa44c22fe2ff28b0da59cecfce9d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bd3a0d94c39bfa44c22fe2ff28b0da59cecfce9d..pull/587184/head))
Merge: [`9717b888d240ca63382d513629aa2a2db9e3e650`](https://github.com/NixOS/nixpkgs/commit/9717b888d240ca63382d513629aa2a2db9e3e650)

Logs: https://github.com/aciceri/nixpkgs-review-gha/actions/runs/43222314787/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/y3xqfnkp9s48cxl1cqf5kmqmnvpzdk43-sdrangel-8.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/5l35i2nisq70ca1kxzbz7bv03kpj9rbs-sdrangel-8.1.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/svwqz6npfc3faq0lqpys05rpl6y9hjkq-sdrangel-8.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sdrangel

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sdrangel

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- sdrangel
