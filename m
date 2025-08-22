From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport release-25.05] radicle-node: use canonical release reference, add updateScript, modernize, adopt
Date: Fri, 22 Aug 2025 23:47:08 +0000
Message-ID: <435999.c3215959168@nixpkgs.nixlore.dev>
In-Reply-To: <435999@nixpkgs.nixlore.dev>
References: <435999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435999#issuecomment-3215959168
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 435999 -a radicle-node.tests`
Commit: [`8081987e90f57d3a0af55c44393842353f9b7115`](https://github.com/NixOS/nixpkgs/commit/8081987e90f57d3a0af55c44393842353f9b7115) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8081987e90f57d3a0af55c44393842353f9b7115..pull/435999/head))
Merge: [`10d97d423d72eae7c5e3222411059cebfaa0dca6`](https://github.com/NixOS/nixpkgs/commit/10d97d423d72eae7c5e3222411059cebfaa0dca6)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17167904294

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-435999-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/89ri7db8lh8i757aj2xk8caa46miv7h9-radicle-node-1.3.0 \
  /nix/store/jimyrv2djy7hsr9kwplir55nxi113rnd-radicle-node-1.3.0-basic-test \
  /nix/store/8q1yjv2wll65xfy8slw5wybwhzxzx01r-config.json \
  /nix/store/zd6q2h9zj1gc40ci1ksdd21k6w2zqw3z-config.json \
  /nix/store/w7skvdwziy2vji8y8bxrwf5w6vzmr9xx-vm-test-run-radicle \
  /nix/store/frzma8allg94i9pdv17767fd28ck5i9a-radicle-tui-0.6.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-435999-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ns42pc6bmxvd404ip6yasq5mrmcmzw0y-radicle-node-1.3.0 \
  /nix/store/ylh92f4srkg818dvg0fbps8zq5fhcd8g-radicle-node-1.3.0-basic-test \
  /nix/store/cvxhv3p82qxmnzgf1y2h5i5rxxsprp7v-config.json \
  /nix/store/95hc776z2a73aj8j940n0d0vnjyg0x5y-config.json \
  /nix/store/2qrqjaw094r4r9zz5zbbdg37bvp2zapr-radicle-tui-0.6.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-435999-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/qpylwnqz4905wvn66v1lmkvv0ws2ffky-radicle-node-1.3.0 \
  /nix/store/wz5y2g1722yjpkps0xqz8181bvbcn9g4-radicle-node-1.3.0-basic-test \
  /nix/store/wmr2d7s48282cjs6jnyi02anvk27v57k-config.json \
  /nix/store/vr5qy175gmnm2ibv7740waarq72knbd7-radicle-tui-0.6.0
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- radicle-node
- radicle-node.tests.basic
- radicle-node.tests.nixos-build.checkConfig-failure
- radicle-node.tests.nixos-build.checkConfig-success
- radicle-node.tests.nixos-run
- radicle-tui

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- radicle-node
- radicle-node.tests.basic
- radicle-node.tests.nixos-build.checkConfig-failure
- radicle-node.tests.nixos-build.checkConfig-success
- radicle-tui

  :grey_question: 1 package not supported by the current system:

- radicle-node.tests.nixos-run

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package still failing to build (also failed on release-25.05):

- radicle-node.tests.nixos-build.checkConfig-success

  :white_check_mark: 4 packages built:

- radicle-node
- radicle-node.tests.basic
- radicle-node.tests.nixos-build.checkConfig-failure
- radicle-tui

  :grey_question: 1 package not supported by the current system:

- radicle-node.tests.nixos-run

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package still failing to build (also failed on release-25.05):

- radicle-node.tests.nixos-build.checkConfig-success

  :white_check_mark: 4 packages built:

- radicle-node
- radicle-node.tests.basic
- radicle-node.tests.nixos-build.checkConfig-failure
- radicle-tui

  :grey_question: 1 package not supported by the current system:

- radicle-node.tests.nixos-run
