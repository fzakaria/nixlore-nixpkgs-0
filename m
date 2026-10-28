From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simpledbus: 1.2.0 -> 1.3.0
Date: Wed, 28 Oct 2026 21:14:05 +0000
Message-ID: <579906.c6480843515@nixpkgs.nixlore.dev>
In-Reply-To: <579906@nixpkgs.nixlore.dev>
References: <579906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579906#issuecomment-6480843515
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`bfa707b`](https://github.com/Defelo/nixpkgs-review-gha/commit/bfa707b6886559a5de1a37f382be1963e1d22ad8))

Command: `nixpkgs-review pr 579906`
Commit: [`c2ed90ee6556c9565fe05665ece847719ad9e2d7`](https://github.com/NixOS/nixpkgs/commit/c2ed90ee6556c9565fe05665ece847719ad9e2d7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c2ed90ee6556c9565fe05665ece847719ad9e2d7..pull/579906/head))
Merge: [`9fc53149a1172abe20679db650841732e6ac38f4`](https://github.com/NixOS/nixpkgs/commit/9fc53149a1172abe20679db650841732e6ac38f4)

Logs: https://github.com/aciceri/nixpkgs-review-gha/actions/runs/40769718776/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/m65rmppga2sjdhybqdj24h7558p3dbjp-simpledbus-1.3.0 \
  /nix/store/q6qbsfy58f7l64b1l14brqr968am9wij-zmkbatx-1.0.1 \
  /nix/store/qmqmpk6h5112vrkdr86m23k807y1n72d-simpledbus-1.3.0-dev
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/p8qcqi23808v5vj4gpj8yd0b3lcnzhr3-zmkbatx-1.0.1 \
  /nix/store/8cbdpy3ciwl3qk38fb0wg4460icz9c7n-simpledbus-1.3.0-dev \
  /nix/store/y9cmjamz55a8m1inyxka785jiqzcs5y5-simpledbus-1.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- simpledbus
- zmkbatx

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- simpledbus
- zmkbatx
