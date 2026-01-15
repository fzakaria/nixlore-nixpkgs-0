From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] radicle-node: 1.5.0 -> 1.6.0, refactor package tests
Date: Thu, 15 Jan 2026 17:46:30 +0000
Message-ID: <480403.c3756116269@nixpkgs.nixlore.dev>
In-Reply-To: <480403@nixpkgs.nixlore.dev>
References: <480403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480403#issuecomment-3756116269
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 480403 -a radicle-node.tests`
Commit: [`ba9fc82f20fcd069b9390e2f2509775411cde03b`](https://github.com/NixOS/nixpkgs/commit/ba9fc82f20fcd069b9390e2f2509775411cde03b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ba9fc82f20fcd069b9390e2f2509775411cde03b..pull/480403/head))
Merge: [`98885fd4eb0ce52177c83ee8162a0d7122e8629c`](https://github.com/NixOS/nixpkgs/commit/98885fd4eb0ce52177c83ee8162a0d7122e8629c)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/21038841432

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-480403-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ly5hsc7qb2fbqjdcw0x1by3d6imr3a0w-radicle-ci-broker-0.24.0 \
  /nix/store/n7w8s879qsa5gs6d4417rv9ycj4zabhn-radicle-desktop-0.8.0 \
  /nix/store/pxc9zq7vw3am81nyba0a6b0cxr1wr3yk-radicle-job-0.4.0 \
  /nix/store/6fq0isnif6b79q3fbhbjv78i68rzikl4-radicle-native-ci-0.11.1 \
  /nix/store/6lahjpw9wpyf457n4j30d1x5rrh1xk69-radicle-node-1.6.0 \
  /nix/store/cvqaifjlk5g5a3v493v4mwfv1qjasq83-radicle-node-basic-test \
  /nix/store/6y0vgq5lqksjixbijpxfzz1yjvpvxplh-vm-test-run-radicle \
  /nix/store/k9cn225cjkx2smr4fgrklihzl2hb5dn1-radicle-tui-0.6.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-480403-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/h2pvr5ll6i28img6wws55gfik108ch8r-radicle-ci-broker-0.24.0 \
  /nix/store/z5sjh3z3f5znifz25dk53iyjga6gmkr4-radicle-desktop-0.8.0 \
  /nix/store/pwh955036scdfkzkb7sp67lg3xh8vgkp-radicle-job-0.4.0 \
  /nix/store/a15bxkkg0xgsclw7wg1vlaf70ghiswh0-radicle-native-ci-0.11.1 \
  /nix/store/ynbdpwi61s5lkm2kssd0awia770gvj1r-radicle-node-1.6.0 \
  /nix/store/r5f3gy614ksy31wpx8zi1l71f3fcvh6n-radicle-node-basic-test \
  /nix/store/whqzk04kgdiybrapf4qy3kp4iai1hak5-radicle-tui-0.6.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-480403-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/51xb9666dvmr8gzivygp9ix0pp9ica3f-radicle-ci-broker-0.24.0 \
  /nix/store/9qnky1lj82yjy15kb8x5mbw3341q527i-radicle-job-0.4.0 \
  /nix/store/2n4kjw7hbmds2fzycv7gj0x9kpxyil49-radicle-native-ci-0.11.1 \
  /nix/store/cbbz1jv8ynhcjpraawli56qb4xmy68cg-radicle-node-1.6.0 \
  /nix/store/2zy6a53kfbxqlnf9c7vnl6b49m7kfcbq-radicle-node-basic-test \
  /nix/store/q0jz73xj8z9977plb3qadbbysnvph884-radicle-tui-0.6.0
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- radicle-ci-broker
- radicle-desktop
- radicle-job
- radicle-native-ci
- radicle-node
- radicle-node.tests.basic
- radicle-node.tests.nixos-run
- radicle-tui

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- radicle-ci-broker
- radicle-desktop
- radicle-job
- radicle-native-ci
- radicle-node
- radicle-node.tests.basic
- radicle-tui

  :grey_question: 1 package not supported by the current system:

- radicle-node.tests.nixos-run

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 6 packages built:

- radicle-ci-broker
- radicle-job
- radicle-native-ci
- radicle-node
- radicle-node.tests.basic
- radicle-tui

  :grey_question: 1 package not supported by the current system:

- radicle-node.tests.nixos-run
