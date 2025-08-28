From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aerc: 0.20.1 -> 0.21.0
Date: Thu, 28 Aug 2025 11:22:19 +0000
Message-ID: <437884.c3233098517@nixpkgs.nixlore.dev>
In-Reply-To: <437884@nixpkgs.nixlore.dev>
References: <437884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437884#issuecomment-3233098517
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 437884`
Commit: [`b920c5d88c49542c77d29226588e5f63720b341f`](https://github.com/NixOS/nixpkgs/commit/b920c5d88c49542c77d29226588e5f63720b341f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b920c5d88c49542c77d29226588e5f63720b341f..pull/437884/head))
Merge: [`b9398c7638abf7f527d8a89a9f5e15fed95b4a93`](https://github.com/NixOS/nixpkgs/commit/b9398c7638abf7f527d8a89a9f5e15fed95b4a93)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17293958778

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-437884-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/gida1fmca3r9wjhz34qrw9q8m5103n9g-aerc-0.21.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-437884-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/grx0ass01rg2j36wkzg9wr9jkbl3cbvp-aerc-0.21.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-437884-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/czzzz51p110wlhywn7iq080317icz6r7-aerc-0.21.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- aerc

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- aerc

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package still failing to build (also failed on master):

- aerc

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- aerc
