From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] attic-client: Use nixVersions.nix_2_34
Date: Thu, 25 Jun 2026 08:29:09 +0000
Message-ID: <535125.c4797305071@nixpkgs.nixlore.dev>
In-Reply-To: <535125@nixpkgs.nixlore.dev>
References: <535125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535125#issuecomment-4797305071
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`620301f`](https://github.com/Defelo/nixpkgs-review-gha/commit/620301f0c7cab80fc75b3bd4ac8e05d5c8e1d561))

Command: `nixpkgs-review pr 535125`
Commit: [`26bf1a7697fabfbf07787931a1c052e9dd79b2d4`](https://github.com/NixOS/nixpkgs/commit/26bf1a7697fabfbf07787931a1c052e9dd79b2d4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/26bf1a7697fabfbf07787931a1c052e9dd79b2d4..pull/535125/head))
Merge: [`29e372a37c02b7cdc7c0f2a758a38603ab332a00`](https://github.com/NixOS/nixpkgs/commit/29e372a37c02b7cdc7c0f2a758a38603ab332a00)

Logs: https://github.com/aciceri/nixpkgs-review-gha/actions/runs/28156253157/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/askrdag6gnnrjrxa5bbzrj52jyk0qrmb-attic-0-unstable-2026-06-14
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/rvag70as5z2zifsxblfhdgav5jy8ixrq-attic-0-unstable-2026-06-14
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/fd3arkvqcgaabzfzbgadyis8rsfymx5j-attic-0-unstable-2026-06-14
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/f7ddcwbvksfsab0axlmn4xk39c1p6v6b-attic-0-unstable-2026-06-14
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- attic-client

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- attic-client

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- attic-client

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- attic-client
