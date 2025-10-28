From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] radicle-job: 0.3.0 -> 0.4.0
Date: Tue, 28 Oct 2025 22:31:29 +0000
Message-ID: <456596.c3458822359@nixpkgs.nixlore.dev>
In-Reply-To: <456596@nixpkgs.nixlore.dev>
References: <456596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456596#issuecomment-3458822359
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 456596 -a nixosTests.radicle-ci-broker`
Commit: [`4fe84f18c844575f5570e10c3f1b4e58995f5136`](https://github.com/NixOS/nixpkgs/commit/4fe84f18c844575f5570e10c3f1b4e58995f5136) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4fe84f18c844575f5570e10c3f1b4e58995f5136..pull/456596/head))
Merge: [`e02a45e690421be39c17d0972eca3e485c58ea57`](https://github.com/NixOS/nixpkgs/commit/e02a45e690421be39c17d0972eca3e485c58ea57)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/18890695637

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-456596-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ab96kl25ik5wl4amqg0dznq9zrsl9shx-vm-test-run-radicle-ci-broker \
  /nix/store/4i794wyklkhh8zkrw9wl7p2aw3hama5l-radicle-job-0.4.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-456596-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/8xcp8h79mbmwq9i5wx69cbyzy5jwwdj3-radicle-job-0.4.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-456596-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/v1bi61psgb8bhg72h5pnv2va9m4flvvb-radicle-job-0.4.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-456596-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/f49r04lrwssx0i8dk7v290gw6away10b-radicle-job-0.4.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- nixosTests.radicle-ci-broker

  :white_check_mark: 1 package built:

- radicle-job

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- radicle-job

  :grey_question: 1 package not supported by the current system:

- nixosTests.radicle-ci-broker

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- radicle-job

  :grey_question: 1 package not supported by the current system:

- nixosTests.radicle-ci-broker

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- radicle-job

  :grey_question: 1 package not supported by the current system:

- nixosTests.radicle-ci-broker
