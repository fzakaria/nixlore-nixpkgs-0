From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chhoto-url: 6.2.13 -> 6.3.0
Date: Sun, 31 Aug 2025 21:03:44 +0000
Message-ID: <439006.c3240409785@nixpkgs.nixlore.dev>
In-Reply-To: <439006@nixpkgs.nixlore.dev>
References: <439006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439006#issuecomment-3240409785
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 439006 -a chhoto-url.tests`
Commit: [`1f164a442aa4c4e57b63002dd52df9174a18a142`](https://github.com/NixOS/nixpkgs/commit/1f164a442aa4c4e57b63002dd52df9174a18a142) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1f164a442aa4c4e57b63002dd52df9174a18a142..pull/439006/head))
Merge: [`740e1af9e2e27fdf0cb6a84ae622cae4a77b4a6d`](https://github.com/NixOS/nixpkgs/commit/740e1af9e2e27fdf0cb6a84ae622cae4a77b4a6d)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17362167854

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-439006-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5by15h87zvwb10si17qfns7mr2h8ihl3-chhoto-url-6.3.0 \
  /nix/store/h52k82grjhpirwk3138kf2dp5raqa2sb-vm-test-run-chhoto-url
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-439006-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/s2yl06a9wd16y0g04hm0zvbw4chvnh47-chhoto-url-6.3.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-439006-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/fkknrzkvm83jaf1m4dq3i6ay0xz3dr7w-chhoto-url-6.3.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-439006-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/182jdn23vz5bpz7zkjbk43mwylq6bn2j-chhoto-url-6.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- chhoto-url
- chhoto-url.tests.chhoto-url

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- chhoto-url

  :grey_question: 1 package not supported by the current system:

- chhoto-url.tests.chhoto-url

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- chhoto-url

  :grey_question: 1 package not supported by the current system:

- chhoto-url.tests.chhoto-url

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- chhoto-url

  :grey_question: 1 package not supported by the current system:

- chhoto-url.tests.chhoto-url
