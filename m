From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] amule: 3.0.1 -> 3.1.0; amule-api: init
Date: Fri, 02 Oct 2026 20:50:31 +0000
Message-ID: <568736.c5961268401@nixpkgs.nixlore.dev>
In-Reply-To: <568736@nixpkgs.nixlore.dev>
References: <568736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568736#issuecomment-5961268401
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a0a3a8d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a0a3a8d4d39bb1d3194f269c61a9b7e3ef2e8bb9))

Command: `nixpkgs-review pr 568736`
Commit: [`7eed8d2b903c9717a97b8661da13f5aeba3b3027`](https://github.com/NixOS/nixpkgs/commit/7eed8d2b903c9717a97b8661da13f5aeba3b3027) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7eed8d2b903c9717a97b8661da13f5aeba3b3027..pull/568736/head))
Merge: [`ae1a50a97c8f45f55d17f570aa9e30d6e67b3ef9`](https://github.com/NixOS/nixpkgs/commit/ae1a50a97c8f45f55d17f570aa9e30d6e67b3ef9)

Logs: https://github.com/aciceri/nixpkgs-review-gha/actions/runs/37061061789/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/sh3kxkngck8r0iaq896r8ly4hjm6rywa-amule-api-3.1.0 \
  /nix/store/baf6pchna8d78ys6y2k6qd5803177wy3-amule-web-3.1.0 \
  /nix/store/zk4n7x804r9bha5d87fcz0v07v88wmsv-amule-cmd-3.1.0 \
  /nix/store/1f0icy46jv9dhlcwm45z5cz6xrgc69r0-amule-daemon-3.1.0 \
  /nix/store/j0g0z2k7ih5lzcmlnrdyvx96x278d7a7-amule-3.1.0 \
  /nix/store/dn7hshk8mk112xk3l37xgfzwiji1sviq-amule-gui-3.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/0yrb2gfbyrk51w6hvr1h0hv28sk9h0n1-amule-cmd-3.1.0 \
  /nix/store/f2z5x7mbxyhm3iva2cf4qjvbl2bdqp36-amule-3.1.0 \
  /nix/store/d2hsiai6s7vzwd2f64r9g0qj0dvgj4id-amule-daemon-3.1.0 \
  /nix/store/bv75rpjbigcahp39hcdmhfmzxsa9mdci-amule-api-3.1.0 \
  /nix/store/jchb05mifligbbdajy4j16iz932kw4dl-amule-web-3.1.0 \
  /nix/store/17vy7b3xs3xvz4masgqimsfza2g4xj08-amule-gui-3.1.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/5jqr1j22s935axxa2wkvnw8zqsd4cbg0-amule-web-3.1.0 \
  /nix/store/5vqz9ib460x48mhxn8byyg2wm3x6winx-amule-cmd-3.1.0 \
  /nix/store/f96mrg4r60m4y11mvbyw7jza40dh2r82-amule-daemon-3.1.0 \
  /nix/store/qgjd66iik3a6m1i8qnp56r56qzwdyiai-amule-gui-3.1.0 \
  /nix/store/3hkykgc7c7zs11v2lfx4zkcsxn8nrsp1-amule-api-3.1.0 \
  /nix/store/qnx060wyp4rrsvniv8076jc3fa341ddn-amule-3.1.0
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 6 packages built:

- amule
- amule-daemon
- amule-gui
- amule-web
- amule-api
- amule-cmd

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 6 packages built:

- amule
- amule-daemon
- amule-gui
- amule-web
- amule-api
- amule-cmd

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 6 packages built:

- amule
- amule-api
- amule-cmd
- amule-daemon
- amule-gui
- amule-web
