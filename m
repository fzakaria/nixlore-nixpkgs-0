From: "MCSeekeri" <MCSeekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geph: 0.2.102 -> 0.3.10
Date: Tue, 15 Sep 2026 15:06:24 +0000
Message-ID: <563563.c5682646772@nixpkgs.nixlore.dev>
In-Reply-To: <563563@nixpkgs.nixlore.dev>
References: <563563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563563#issuecomment-5682646772
X-GitHub-Login: MCSeekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d5406bd`](https://github.com/Defelo/nixpkgs-review-gha/commit/d5406bd898086f9664e811afd875cd573ad6f860))

Command: `nixpkgs-review pr 563563`
Commit: [`a5c9f5b6711506bedf9559a69c5028436313e4a1`](https://github.com/NixOS/nixpkgs/commit/a5c9f5b6711506bedf9559a69c5028436313e4a1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a5c9f5b6711506bedf9559a69c5028436313e4a1..pull/563563/head))
Merge: [`89ebeff6053e57d74dd8899814e9eec27335f6a3`](https://github.com/NixOS/nixpkgs/commit/89ebeff6053e57d74dd8899814e9eec27335f6a3)

Logs: https://github.com/MCSeekeri/nixpkgs-review-gha/actions/runs/34981910609/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://naomi.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    naomi.cachix.org-1:hxey2ZitN/9pXiP9hPiZfCI+jzd4jJiaTzJQZIfaj9o=
  ' \
  /nix/store/jymi8pb07hsw9j7x4iriq0fm845jl8yk-geph5-0.3.10
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://naomi.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    naomi.cachix.org-1:hxey2ZitN/9pXiP9hPiZfCI+jzd4jJiaTzJQZIfaj9o=
  ' \
  /nix/store/irgvyfwfqpva3mpbsmjnrbpm9fnizw3q-geph5-0.3.10
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- geph

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- geph

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- geph
