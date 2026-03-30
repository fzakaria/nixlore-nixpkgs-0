From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] radicle-node: 1.7.1 -> 1.8.0; radicle-node-unstable: 1.8.0-rc.3 -> 1.8.0
Date: Mon, 30 Mar 2026 14:08:56 +0000
Message-ID: <504984.c4155343813@nixpkgs.nixlore.dev>
In-Reply-To: <504984@nixpkgs.nixlore.dev>
References: <504984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504984#issuecomment-4155343813
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 504984 -a nixosTests.radicle-ci-broker -a radicle-node.tests -a radicle-node-unstable.tests`
Commit: [`578e1a77b29ac6de6641ed1af3ab7ece0b0edc66`](https://github.com/NixOS/nixpkgs/commit/578e1a77b29ac6de6641ed1af3ab7ece0b0edc66) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/578e1a77b29ac6de6641ed1af3ab7ece0b0edc66..pull/504984/head))
Merge: [`5e8df525223f29e717902690d64960572a000471`](https://github.com/NixOS/nixpkgs/commit/5e8df525223f29e717902690d64960572a000471)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/23745946958

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504984-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/71byk3h6xf54ppzrsddxkqj7vm001bl0-radicle-ci-broker-0.27.0 \
  /nix/store/614ya24cgidknk73gscs6ccmi50qzb5c-radicle-desktop-0.8.0 \
  /nix/store/xzi0pidy5fmgsf7sl75khw7sz3pgidm3-radicle-job-0.5.2 \
  /nix/store/8awnfb8jrvc9dv9p2l6nswdzvcm53zjs-radicle-node-1.8.0 \
  /nix/store/cgrdfacm30fn9gfma22j9m9hfmpa1598-radicle-node-basic-test \
  /nix/store/zmi7wz00ar0a4zzjrpapq6v59hjr7z1g-vm-test-run-radicle \
  /nix/store/0x0vxdh7h0q805hg82v1pfwidxqfbgv6-radicle-tui-0.7.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504984-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6qh9plgwmdy0qalki7qcia3sii3nf1ba-radicle-ci-broker-0.27.0 \
  /nix/store/7cqjysvs3jsmdwa00v0v7crn3vind6c4-radicle-desktop-0.8.0 \
  /nix/store/8bl4fv5ylz8br1z27v2x1skxmf6m6x3r-radicle-job-0.5.2 \
  /nix/store/shqdq8fh9n41kybzxy48vpqjfra682gm-radicle-node-1.8.0 \
  /nix/store/5zb20z5ss1zns34clx3npfw80s3h6hmi-radicle-node-basic-test \
  /nix/store/zws8jg9gs2pnflbzvlabra5qrmha88li-radicle-tui-0.7.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-504984-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/zbd4m256sjckrywxxh1vv7vnqm10gvx0-radicle-ci-broker-0.27.0 \
  /nix/store/98nxmn6c5yv1325b2nqj2c74hvmmik9a-radicle-job-0.5.2 \
  /nix/store/h30hkwgrw7n5n5qwwpgpgarxzwdjp2mx-radicle-node-1.8.0 \
  /nix/store/gdv0j97lnndhiam5vygyc10yhdmshcn1-radicle-node-basic-test \
  /nix/store/9id0a63xx9rv8d9g07bqdv5vyx1s86jw-radicle-tui-0.7.0
```
---
### `x86_64-linux`

  :x: 2 packages still failing to build (also failed on release-25.11):

- nixosTests.radicle-ci-broker (radicle-node-unstable.tests.ci-broker, radicle-node.tests.ci-broker)
- radicle-native-ci

  :white_check_mark: 7 packages built:

- radicle-ci-broker
- radicle-desktop
- radicle-job
- radicle-node (radicle-node-unstable)
- radicle-node.tests.basic (radicle-node-unstable.tests.basic)
- radicle-node.tests.nixos-run (radicle-node-unstable.tests.nixos-run)
- radicle-tui

---
### `aarch64-linux`

  :x: 1 package still failing to build (also failed on release-25.11):

- radicle-native-ci

  :white_check_mark: 6 packages built:

- radicle-ci-broker
- radicle-desktop
- radicle-job
- radicle-node (radicle-node-unstable)
- radicle-node.tests.basic (radicle-node-unstable.tests.basic)
- radicle-tui

  :grey_question: 2 packages not supported by the current system:

- nixosTests.radicle-ci-broker (radicle-node-unstable.tests.ci-broker, radicle-node.tests.ci-broker)
- radicle-node.tests.nixos-run (radicle-node-unstable.tests.nixos-run)

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package still failing to build (also failed on release-25.11):

- radicle-native-ci

  :white_check_mark: 5 packages built:

- radicle-ci-broker
- radicle-job
- radicle-node (radicle-node-unstable)
- radicle-node.tests.basic (radicle-node-unstable.tests.basic)
- radicle-tui

  :grey_question: 3 packages not supported by the current system:

- nixosTests.radicle-ci-broker
- radicle-node.tests.ci-broker (radicle-node-unstable.tests.ci-broker)
- radicle-node.tests.nixos-run (radicle-node-unstable.tests.nixos-run)
