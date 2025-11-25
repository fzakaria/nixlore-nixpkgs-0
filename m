From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] olivetin: 2025.11.11 -> 2025.11.25
Date: Tue, 25 Nov 2025 18:26:53 +0000
Message-ID: <465010.c3576987765@nixpkgs.nixlore.dev>
In-Reply-To: <465010@nixpkgs.nixlore.dev>
References: <465010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465010#issuecomment-3576987765
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 465010 -a olivetin.tests`
Commit: [`4d29689240572958d1a99f74588ddf0eebc870be`](https://github.com/NixOS/nixpkgs/commit/4d29689240572958d1a99f74588ddf0eebc870be) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4d29689240572958d1a99f74588ddf0eebc870be..pull/465010/head))
Merge: [`903abdedb036a6558582f311e2c4d5823101ec1d`](https://github.com/NixOS/nixpkgs/commit/903abdedb036a6558582f311e2c4d5823101ec1d)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/19679673807

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-465010-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/wrasjdbnsx03lffaq077cjwlxksv1n19-olivetin-2025.11.25 \
  /nix/store/6x4jgssj9c5zvk5704csj1aqn444i7z4-vm-test-run-olivetin
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-465010-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/bgvin5pyn6kqgnihpdb07aymn8l3havc-olivetin-2025.11.25
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-465010-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/7l2bvm1zngdb6dx5hmqb442hvsljh0an-olivetin-2025.11.25
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-465010-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/0gdpfh2z8qyws73lpq1pz9jhf9vx3k8v-olivetin-2025.11.25
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- olivetin
- olivetin.tests.olivetin

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- olivetin

  :grey_question: 1 package not supported by the current system:

- olivetin.tests.olivetin

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- olivetin

  :grey_question: 1 package not supported by the current system:

- olivetin.tests.olivetin

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- olivetin

  :grey_question: 1 package not supported by the current system:

- olivetin.tests.olivetin
