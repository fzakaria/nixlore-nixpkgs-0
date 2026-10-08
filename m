From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helix: expose default `grammarsOverlay`
Date: Thu, 08 Oct 2026 11:06:47 +0000
Message-ID: <562257.c6058511110@nixpkgs.nixlore.dev>
In-Reply-To: <562257@nixpkgs.nixlore.dev>
References: <562257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562257#issuecomment-6058511110
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`af6a071`](https://github.com/Defelo/nixpkgs-review-gha/commit/af6a071a7258d67caa963aefd0b41aa6d9a38f9c))

Command: `nixpkgs-review pr 562257`
Commit: [`afd3d96cb4134ed1b9bbfda2ec4333b0294e9976`](https://github.com/NixOS/nixpkgs/commit/afd3d96cb4134ed1b9bbfda2ec4333b0294e9976) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/afd3d96cb4134ed1b9bbfda2ec4333b0294e9976..pull/562257/head))
Merge: [`df75df7837d8a59b9ca221106bcb0032a13586e0`](https://github.com/NixOS/nixpkgs/commit/df75df7837d8a59b9ca221106bcb0032a13586e0)

Logs: https://github.com/aciceri/nixpkgs-review-gha/actions/runs/37767416941/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/04c9sf2sq49pflnnkkr8fc4y16ailyya-steelix-0-unstable-2026-09-26
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- steelix

---
### `aarch64-linux`

  :x: 1 package failed to build:

- steelix

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- steelix
