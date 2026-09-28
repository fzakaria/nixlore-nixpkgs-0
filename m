From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steelix: 0-unstable-2026-05-21 -> 0-unstable-2026-09-26
Date: Mon, 28 Sep 2026 09:13:09 +0000
Message-ID: <567760.c5866940385@nixpkgs.nixlore.dev>
In-Reply-To: <567760@nixpkgs.nixlore.dev>
References: <567760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567760#issuecomment-5866940385
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`05be241`](https://github.com/Defelo/nixpkgs-review-gha/commit/05be2410ba6775b612fe733127703ec71b3b3425))

Command: `nixpkgs-review pr 567760`
Commit: [`4b383bc744c9d1035165066ab80a83f4272b4ead`](https://github.com/NixOS/nixpkgs/commit/4b383bc744c9d1035165066ab80a83f4272b4ead) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4b383bc744c9d1035165066ab80a83f4272b4ead..pull/567760/head))
Merge: [`1b98199d57ace21a6f16b08143f130dd33028bab`](https://github.com/NixOS/nixpkgs/commit/1b98199d57ace21a6f16b08143f130dd33028bab)

Logs: https://github.com/aciceri/nixpkgs-review-gha/actions/runs/36400031400/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/pfcqk0rjzy2kq7mhiqij07sj416fm6vi-steelix-0-unstable-2026-09-26
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/d2yx79mavdajp865h6gnnad8w7x2ss3d-steelix-0-unstable-2026-09-26
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/j2hggb8w54jpsrh37w094cy1nqj3y93w-steelix-0-unstable-2026-09-26
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- steelix

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- steelix

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- steelix
