From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zipline: 4.4.1 -> 4.4.2
Date: Sun, 15 Feb 2026 13:18:49 +0000
Message-ID: <490657.c3904434831@nixpkgs.nixlore.dev>
In-Reply-To: <490657@nixpkgs.nixlore.dev>
References: <490657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490657#issuecomment-3904434831
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 490657 -a zipline.tests`
Commit: [`ce95f3aea90f593b679d4729a08a9260e727fc89`](https://github.com/NixOS/nixpkgs/commit/ce95f3aea90f593b679d4729a08a9260e727fc89) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ce95f3aea90f593b679d4729a08a9260e727fc89..pull/490657/head))
Merge: [`ca74009a2f9a48663b16a1af7401ddfeb4f69feb`](https://github.com/NixOS/nixpkgs/commit/ca74009a2f9a48663b16a1af7401ddfeb4f69feb)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/22036250866

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-490657-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6vab19759kpan4ah0p7i6lr5bk61crn8-zipline-4.4.2 \
  /nix/store/crppkdkrh4144fznw48ca36nmgnksp04-vm-test-run-zipline
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-490657-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/s1d2w2989aghvmvycyn55316i9d0c2il-zipline-4.4.2
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- zipline
- zipline.tests.zipline

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zipline

  :grey_question: 1 package not supported by the current system:

- zipline.tests.zipline
