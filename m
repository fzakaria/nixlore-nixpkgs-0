From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anubis: 1.21.3 -> 1.22.0
Date: Wed, 10 Sep 2025 23:29:59 +0000
Message-ID: <441067.c3276843754@nixpkgs.nixlore.dev>
In-Reply-To: <441067@nixpkgs.nixlore.dev>
References: <441067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441067#issuecomment-3276843754
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 441067 -a anubis.tests`
Commit: [`a9df711087546c44e28a4a236071744939aabee7`](https://github.com/NixOS/nixpkgs/commit/a9df711087546c44e28a4a236071744939aabee7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a9df711087546c44e28a4a236071744939aabee7..pull/441067/head))
Merge: [`986021517be1ceacdc89271a224a1c71c91b4b74`](https://github.com/NixOS/nixpkgs/commit/986021517be1ceacdc89271a224a1c71c91b4b74)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17629158400

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-441067-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/klw1hwmksmb71q0imd74bbg2b6ipyxdx-anubis-1.22.0 \
  /nix/store/7z5k3y1hvfc09cxgz50xn61m3b17pi8k-vm-test-run-anubis
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-441067-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/14wsnc0w09k11nza29km4y8s7k4rxnb7-anubis-1.22.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-441067-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/8i4rikqdjx23mkdsfg3rq87vvv2rgqxd-anubis-1.22.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-441067-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/2l288dn1a8mncfm5zmis1awlrb4fhvb2-anubis-1.22.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- anubis
- anubis.tests.anubis

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- anubis

  :grey_question: 1 package not supported by the current system:

- anubis.tests.anubis

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- anubis

  :grey_question: 1 package not supported by the current system:

- anubis.tests.anubis

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- anubis

  :grey_question: 1 package not supported by the current system:

- anubis.tests.anubis
