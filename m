From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flap-alerted: init at 4.5.0; nixos/flap-alerted: init module
Date: Thu, 28 May 2026 20:52:53 +0000
Message-ID: <524652.c4568144687@nixpkgs.nixlore.dev>
In-Reply-To: <524652@nixpkgs.nixlore.dev>
References: <524652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524652#issuecomment-4568144687
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#524652](https://github.com/NixOS/nixpkgs/pull/524652)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 524652 -a flap-alerted.tests`
Commit: [`69ba99bab1338c417c3235d2c18fc53b8094424b`](https://github.com/NixOS/nixpkgs/commit/69ba99bab1338c417c3235d2c18fc53b8094424b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/69ba99bab1338c417c3235d2c18fc53b8094424b..pull/524652/head))
Merge: [`e185473fe07b4b387bb3c9a4c146108474f3c981`](https://github.com/NixOS/nixpkgs/commit/e185473fe07b4b387bb3c9a4c146108474f3c981)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/26599713144

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-524652-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1ghvfvkd3svdr6am31ddjnsqxcavjy8h-flap-alerted-4.4.2 \
  /nix/store/pkcfax9342ycwdr4nz4bf6l9v575d4sv-vm-test-run-flap-alerted
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-524652-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/63kk85pi2r9rqn4xblj8gb2q07zgz8r8-flap-alerted-4.4.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-524652-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/izd9g1fr34kwjaiqfc4w366vg64vb57i-flap-alerted-4.4.2
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 2 packages built:

- flap-alerted
- flap-alerted.tests.flap-alerted

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- flap-alerted

  :grey_question: 1 package not supported by the current system:

- flap-alerted.tests.flap-alerted

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- flap-alerted

  :grey_question: 1 package not supported by the current system:

- flap-alerted.tests.flap-alerted
