From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-node-unstable: 1.7.1 -> 1.8.0-rc.2
Date: Wed, 25 Mar 2026 10:53:42 +0000
Message-ID: <503104.c4125567601@nixpkgs.nixlore.dev>
In-Reply-To: <503104@nixpkgs.nixlore.dev>
References: <503104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503104#issuecomment-4125567601
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 503104 -a radicle-node-unstable.tests`
Commit: [`c27ab5eecb5723bbdebcd4dc749d86fe86726690`](https://github.com/NixOS/nixpkgs/commit/c27ab5eecb5723bbdebcd4dc749d86fe86726690) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c27ab5eecb5723bbdebcd4dc749d86fe86726690..pull/503104/head))
Merge: [`b9ddef648cabb96e57a0464fdbb0678da441af6f`](https://github.com/NixOS/nixpkgs/commit/b9ddef648cabb96e57a0464fdbb0678da441af6f)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/23536569846

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-503104-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/0ihb6c27y40kqw1fpnkpgarbb3hkg7m8-radicle-node-1.8.0-rc.2 \
  /nix/store/wk16ckzcvlg87fh8gyrwmxzh8hrwf921-radicle-node-basic-test \
  /nix/store/kwqzrfx3azapjzcdbfyk548v3p1ymxrj-vm-test-run-radicle-ci-broker \
  /nix/store/10qc4cf02z1b0p2zkbp32dj273a6vj9c-vm-test-run-radicle
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-503104-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/pjfb5xfmdd3pkm0jafkj90fi7g4spypr-radicle-node-1.8.0-rc.2 \
  /nix/store/n8w5azk6qgkgmhrdk6nwddih1cxvsb9v-radicle-node-basic-test
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-503104-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/sxyjgc39m8fy3gmqjrjddbysahkznfi2-radicle-node-1.8.0-rc.2 \
  /nix/store/8w55ai426yw3hcmb6ppf0j4znac06zch-radicle-node-basic-test
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- radicle-node-unstable
- radicle-node-unstable.tests.basic
- radicle-node-unstable.tests.ci-broker
- radicle-node-unstable.tests.nixos-run

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- radicle-node-unstable
- radicle-node-unstable.tests.basic

  :grey_question: 2 packages not supported by the current system:

- radicle-node-unstable.tests.ci-broker
- radicle-node-unstable.tests.nixos-run

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- radicle-node-unstable
- radicle-node-unstable.tests.basic

  :grey_question: 2 packages not supported by the current system:

- radicle-node-unstable.tests.ci-broker
- radicle-node-unstable.tests.nixos-run
