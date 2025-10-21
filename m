From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] sigsum: init at 0.11.2
Date: Tue, 21 Oct 2025 21:27:19 +0000
Message-ID: <454353.c3429623227@nixpkgs.nixlore.dev>
In-Reply-To: <454353@nixpkgs.nixlore.dev>
References: <454353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454353#issuecomment-3429623227
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 454353`
Commit: [`f1070389a44f5173a6f8c7defec3f0095977886c`](https://github.com/NixOS/nixpkgs/commit/f1070389a44f5173a6f8c7defec3f0095977886c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f1070389a44f5173a6f8c7defec3f0095977886c..pull/454353/head))
Merge: [`808deb8e6d8b46a5ff07e3df4d1e054697e411d6`](https://github.com/NixOS/nixpkgs/commit/808deb8e6d8b46a5ff07e3df4d1e054697e411d6)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/18697825267

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-454353-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/agasadhhlg6zxr69qlyz1fk7s9rjna2r-sigsum-0.11.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-454353-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/7pncb6vkvxzvv0mj3fm2nkbspn3kk4yw-sigsum-0.11.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-454353-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/iq77wb3gg4yssk19x0f21k7z5y0v74rq-sigsum-0.11.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-454353-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/mbrbn3ipy2h4xln56zjizv3qbc35nj84-sigsum-0.11.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sigsum

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sigsum

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- sigsum

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- sigsum
