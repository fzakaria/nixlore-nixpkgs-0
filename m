From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uiua{,-unstable}: 0.17.0 -> 0.17.1
Date: Tue, 30 Sep 2025 06:32:32 +0000
Message-ID: <447385.c3350170830@nixpkgs.nixlore.dev>
In-Reply-To: <447385@nixpkgs.nixlore.dev>
References: <447385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447385#issuecomment-3350170830
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 447385 -a uiua.tests -a uiua-unstable.tests`
Commit: [`585fcb1b95bbd7837275ea5f0744d14dbab2b04f`](https://github.com/NixOS/nixpkgs/commit/585fcb1b95bbd7837275ea5f0744d14dbab2b04f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/585fcb1b95bbd7837275ea5f0744d14dbab2b04f..pull/447385/head))
Merge: [`1bb5079bbd17dbab95e2e73084f5800dffb6175a`](https://github.com/NixOS/nixpkgs/commit/1bb5079bbd17dbab95e2e73084f5800dffb6175a)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/18120496931

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-447385-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9awnia7zc920v711p50h5sxj201f3dfi-uiua-0.17.1 \
  /nix/store/r7r72x1prqcv4w516bx1wcdmd70l6scl-uiua-test-run \
  /nix/store/4vk6kg1w8zxv8rvvx60zdzhndfryy30q-uiua386-0.17.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-447385-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/8lpn17szqm73d33i7l84nqxj86bmjmz0-uiua-0.17.1 \
  /nix/store/zahxpgc2s65nwabpzzalq16yr5wfpgk1-uiua-test-run \
  /nix/store/m39z4p4jbvxnr0wxnldimxqkckcps0gg-uiua386-0.17.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-447385-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/xbhaa22c87kc9l95d03k66xkynrx8241-uiua-0.17.1 \
  /nix/store/8sspg6l7fywg1vzprf5hlii11ji5v29c-uiua-test-run \
  /nix/store/2j5hn6ndjpq8db3pfj18kxxmg6k450dk-uiua386-0.17.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-447385-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ki8znrkzvr1srzhx9x6dhpxdgzi3y31y-uiua-0.17.1 \
  /nix/store/i7hilvb27d8s72hx43yf8lspmgdj6l8r-uiua-test-run \
  /nix/store/qh6k8smv3dla5x2f10vz6lpf2k0plsav-uiua386-0.17.1
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- uiua (uiua-unstable)
- uiua.tests.run (uiua-unstable.tests.run)
- uiua386

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- uiua (uiua-unstable)
- uiua.tests.run (uiua-unstable.tests.run)
- uiua386

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- uiua (uiua-unstable)
- uiua.tests.run (uiua-unstable.tests.run)
- uiua386

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- uiua (uiua-unstable)
- uiua.tests.run (uiua-unstable.tests.run)
- uiua386
