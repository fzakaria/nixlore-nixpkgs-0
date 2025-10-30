From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.05] aerc: improve filters' wrapping
Date: Thu, 30 Oct 2025 14:57:59 +0000
Message-ID: <456991.c3468454698@nixpkgs.nixlore.dev>
In-Reply-To: <456991@nixpkgs.nixlore.dev>
References: <456991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456991#issuecomment-3468454698
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 456991`
Commit: [`243ef836098e828fb54e8c9180db9cd4c53535f1`](https://github.com/NixOS/nixpkgs/commit/243ef836098e828fb54e8c9180db9cd4c53535f1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/243ef836098e828fb54e8c9180db9cd4c53535f1..pull/456991/head))
Merge: [`0efc7c6b87d8e6972f5645795614f3cbc55c3327`](https://github.com/NixOS/nixpkgs/commit/0efc7c6b87d8e6972f5645795614f3cbc55c3327)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/18944564029

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-456991-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/iv1vwsndgxiwx6pv13p66x8mbabv62i4-aerc-0.21.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-456991-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5z6akrz8z9hsw1sywcnn9rpgrfzsg8i4-aerc-0.21.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-456991-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/0mc0zvs09hc87gdr1sjcdm5nns4mggad-aerc-0.21.0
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

  :x: 1 package failed to build:

- aerc

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- aerc
