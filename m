From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uiua-unstable: 0.17.3 -> 0.18.0-dev.2
Date: Tue, 04 Nov 2025 21:04:03 +0000
Message-ID: <456017.c3488006976@nixpkgs.nixlore.dev>
In-Reply-To: <456017@nixpkgs.nixlore.dev>
References: <456017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456017#issuecomment-3488006976
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 456017 -a uiua.tests -a uiua-unstable.tests`
Commit: [`116ef35d542bc5665bfa8aeeac6a1d4fcd122423`](https://github.com/NixOS/nixpkgs/commit/116ef35d542bc5665bfa8aeeac6a1d4fcd122423) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/116ef35d542bc5665bfa8aeeac6a1d4fcd122423..pull/456017/head))
Merge: [`9220783e3b5807bf27064eff2b82b47058a89052`](https://github.com/NixOS/nixpkgs/commit/9220783e3b5807bf27064eff2b82b47058a89052)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/19082591531

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-456017-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/gp9d1f859bisir6k4f674mz7rav0hayi-uiua-0.18.0-dev.2 \
  /nix/store/3n8hiylqqa4k7glxj6506r54sfm277bn-uiua-test-run \
  /nix/store/b49vl5fg158hc757b1s485i5q0y3g0kf-uiua-test-run
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-456017-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/yyvy4zk3vy9zbzcbf1gla32xbij3kn2b-uiua-0.18.0-dev.2 \
  /nix/store/j0hrbxn3d7djsn1lzg0wdhfyxw98rfsb-uiua-test-run \
  /nix/store/1pnjkmhk1f6pxciqv4jczbdyf89gy0m3-uiua-test-run
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-456017-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/hy364xzp0adw5acb3jfkj5aansd0gl9s-uiua-0.18.0-dev.2 \
  /nix/store/a6p1yx3znvimzkwlmz08h3kqi0pqhg2h-uiua-test-run \
  /nix/store/9zgkzy3mv5w13nn8yxyfsrfgxp88826g-uiua-test-run
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-456017-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/mivl77yf7nakkdn7pzsp4nq0fnrfa3c1-uiua-0.18.0-dev.2 \
  /nix/store/rjp8skpsmc4jfzbzfkiaqzhvq2hz31mc-uiua-test-run \
  /nix/store/3qbcm5gimvz16xqz886a2yf45qw2dbp8-uiua-test-run
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- uiua-unstable
- uiua-unstable.tests.run
- uiua.tests.run

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- uiua-unstable
- uiua-unstable.tests.run
- uiua.tests.run

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- uiua-unstable
- uiua-unstable.tests.run
- uiua.tests.run

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- uiua-unstable
- uiua-unstable.tests.run
- uiua.tests.run
