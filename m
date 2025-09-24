From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] difftastic: 0.64.0 -> 0.65.0
Date: Wed, 24 Sep 2025 08:03:26 +0000
Message-ID: <445732.c3327103794@nixpkgs.nixlore.dev>
In-Reply-To: <445732@nixpkgs.nixlore.dev>
References: <445732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445732#issuecomment-3327103794
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 445732`
Commit: [`b3bf1396321344614bf23c338f466b234aa29996`](https://github.com/NixOS/nixpkgs/commit/b3bf1396321344614bf23c338f466b234aa29996) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b3bf1396321344614bf23c338f466b234aa29996..pull/445732/head))
Merge: [`f34d7f8585d8760a01a860ca41769a1cfa723e63`](https://github.com/NixOS/nixpkgs/commit/f34d7f8585d8760a01a860ca41769a1cfa723e63)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17969913596

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-445732-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/yfks92qv5193v5cjnc4dwl2qslljxj4h-difftastic-0.65.0 \
  /nix/store/bpbk0xwl71r2hr1kxdhwpa4wwvbg3nkm-nix-unit-2.24.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-445732-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6l107baqjnvkprgx06xh8mn63fiqx8af-difftastic-0.65.0 \
  /nix/store/ip0nkbkpcp4l6hh8ys39liq3hjx1dwk5-nix-unit-2.24.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-445732-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/w6yp3q28dfb0kljn1dzg3s8v1zghr81n-difftastic-0.65.0 \
  /nix/store/8260c7qh46ymw3l7r3fzk67y59p3cl25-nix-unit-2.24.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-445732-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/jrdf1yl9w8ggq11madir0cbnirpqphl1-difftastic-0.65.0 \
  /nix/store/0p7qqsbmw8f4jnqaij0nlkd9b83ys0nd-nix-unit-2.24.1
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- difftastic
- nix-unit

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- difftastic
- nix-unit

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- difftastic
- nix-unit

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- difftastic
- nix-unit
