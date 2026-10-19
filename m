From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steelix: 0-unstable-2026-09-30 -> 0-unstable-2026-10-18
Date: Mon, 19 Oct 2026 21:18:05 +0000
Message-ID: <576035.c6277529776@nixpkgs.nixlore.dev>
In-Reply-To: <576035@nixpkgs.nixlore.dev>
References: <576035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576035#issuecomment-6277529776
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 576035`
Commit: [`6b3af99adebeee7a53580ba1286efbae820c7815`](https://github.com/NixOS/nixpkgs/commit/6b3af99adebeee7a53580ba1286efbae820c7815) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6b3af99adebeee7a53580ba1286efbae820c7815..pull/576035/head))
Merge: [`68a0a206e0f4a777242625ae068a9da106829b56`](https://github.com/NixOS/nixpkgs/commit/68a0a206e0f4a777242625ae068a9da106829b56)

Logs: https://github.com/aciceri/nixpkgs-review-gha/actions/runs/39323390203/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/2cxfkikg4ajbpmnmm6ijj7w65635nka2-steelix-0-unstable-2026-10-18
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/sg78sgd5fwgplx6c7pwn5wip3ic62yy4-steelix-0-unstable-2026-10-18
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/8g3m2q9x8sfpmp3xwf02krrd0dv1j5p6-steelix-0-unstable-2026-10-18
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
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- steelix
