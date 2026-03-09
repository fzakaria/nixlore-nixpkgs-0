From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-organizations: 2.5.0 -> 2.6.0
Date: Mon, 09 Mar 2026 15:56:03 +0000
Message-ID: <498151.c4024812296@nixpkgs.nixlore.dev>
In-Reply-To: <498151@nixpkgs.nixlore.dev>
References: <498151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498151#issuecomment-4024812296
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 498151 -a nixosTests.glitchtip`
Commit: [`a7518eedbe8458cc450604f5daabe85bd3e0f3d5`](https://github.com/NixOS/nixpkgs/commit/a7518eedbe8458cc450604f5daabe85bd3e0f3d5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a7518eedbe8458cc450604f5daabe85bd3e0f3d5..pull/498151/head))
Merge: [`e70ac14d5bbcc9c0e1818fdf7352224d46469cd3`](https://github.com/NixOS/nixpkgs/commit/e70ac14d5bbcc9c0e1818fdf7352224d46469cd3)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/22861900715

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-498151-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/35f1w9dxwnqdzd87qrfwd0bkygl2zcgw-glitchtip-5.2.1 \
  /nix/store/cbjz30v99wrrb9n2f8na4435ahfm9fmx-vm-test-run-glitchtip \
  /nix/store/z442bfj6wyfw6878fn1i4k8lxjpjkqnl-python3.13-django-organizations-2.6.0 \
  /nix/store/7qisq787win32hilnpdhy3inggf6m59a-python3.13-django-organizations-2.6.0-dist \
  /nix/store/18s3wwa9pzyx6fd7xld9g08iddmbwmli-python3.14-django-organizations-2.6.0 \
  /nix/store/ikrhzx9lgqnm2bkvb96j9qqvz5bsxbg3-python3.14-django-organizations-2.6.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- nixosTests.glitchtip

  :white_check_mark: 5 packages built:

- glitchtip
- python313Packages.django-organizations
- python313Packages.django-organizations.dist
- python314Packages.django-organizations
- python314Packages.django-organizations.dist
