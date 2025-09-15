From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] dua: 2.31.0 -> 2.32.0
Date: Mon, 15 Sep 2025 19:17:12 +0000
Message-ID: <443244.c3293572287@nixpkgs.nixlore.dev>
In-Reply-To: <443244@nixpkgs.nixlore.dev>
References: <443244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443244#issuecomment-3293572287
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 443244`
Commit: [`29aefc2f6bde1eedbe512eaaab9a59917c90a818`](https://github.com/NixOS/nixpkgs/commit/29aefc2f6bde1eedbe512eaaab9a59917c90a818) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/29aefc2f6bde1eedbe512eaaab9a59917c90a818..pull/443244/head))
Merge: [`059675d76e8b97abc5ceb0aa046645865fe0566f`](https://github.com/NixOS/nixpkgs/commit/059675d76e8b97abc5ceb0aa046645865fe0566f)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17743639248

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-443244-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/f6gfdv5gxa9dc8fjwbdnk5hp7hdm1iy2-dua-2.32.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-443244-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/v5120hkci5y169g65zcjzdzm4j4vp1yd-dua-2.32.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-443244-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/l5bf9q7lk2irsk1k3hwy20f3j99b8gcd-dua-2.32.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-443244-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5pny7nqvwl09hsn57h5f73qm42lfn8q7-dua-2.32.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dua

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dua

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- dua

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- dua
