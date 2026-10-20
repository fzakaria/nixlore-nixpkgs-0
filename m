From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autograder: init at 0-unstable-2026-10-27
Date: Tue, 20 Oct 2026 02:27:40 +0000
Message-ID: <429520.c6281910075@nixpkgs.nixlore.dev>
In-Reply-To: <429520@nixpkgs.nixlore.dev>
References: <429520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429520#issuecomment-6281910075
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 429520`
Commit: [`77159a7158d2c78c561015eb4c5001399686f967`](https://github.com/NixOS/nixpkgs/commit/77159a7158d2c78c561015eb4c5001399686f967) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/77159a7158d2c78c561015eb4c5001399686f967..pull/429520/head))
Merge: [`ac0db251eaf7379aa302bca9a5eda071894d5a10`](https://github.com/NixOS/nixpkgs/commit/ac0db251eaf7379aa302bca9a5eda071894d5a10)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39358478073/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r375lrl4lsk8gavikz3cqcp5gy431ccr-autograder-0-unstable-2026-08-02-dist \
  /nix/store/qdghrjfy1jz7d9ljm6al10pq41nm41nn-autograder-0-unstable-2026-08-02
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q6c1cjxmxakmji2pdrnfv7h8qi0wnz7a-autograder-0-unstable-2026-08-02-dist \
  /nix/store/070imm8mcakf417k48qrr45wynclvxcj-autograder-0-unstable-2026-08-02
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fys8lm7igmnfly6lbii4vhysmis6jlnw-autograder-0-unstable-2026-08-02 \
  /nix/store/xnkpdw7yv2rddar7m217lpc3i44id3pi-autograder-0-unstable-2026-08-02-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- autograder

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- autograder

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- autograder
