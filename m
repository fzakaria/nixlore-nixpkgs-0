From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] radicle-node: use canonical release reference, add updateScript, modernize, adopt
Date: Fri, 22 Aug 2025 06:24:52 +0000
Message-ID: <435071.c3213189861@nixpkgs.nixlore.dev>
In-Reply-To: <435071@nixpkgs.nixlore.dev>
References: <435071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435071#issuecomment-3213189861
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 435071 -a radicle-node.tests`
Commit: [`3c652b8aa9820890a453f520419921b921db0214`](https://github.com/NixOS/nixpkgs/commit/3c652b8aa9820890a453f520419921b921db0214) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3c652b8aa9820890a453f520419921b921db0214..pull/435071/head))
Merge: [`328e3b5d71887ae318cdc5c96f96ebe08791a8b9`](https://github.com/NixOS/nixpkgs/commit/328e3b5d71887ae318cdc5c96f96ebe08791a8b9)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17147390659

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-435071-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/4m27dm2bfvp669p1ncs0gjl60gs2ppkr-radicle-node-1.3.0 \
  /nix/store/ciylkhbc08awdkdbas31qv3xl0ghvwpl-radicle-node-1.3.0-basic-test \
  /nix/store/i9cdvh9afp5jd7rcngkric9ird8805aa-config.json \
  /nix/store/8gsy70zs85a0qhy2s3l4j8scp6gw0dzl-config.json \
  /nix/store/h4by7rs1sd4lraw0y28w7iblp52a8n1h-vm-test-run-radicle \
  /nix/store/d42i6pp262xm9rba5paczvgjq6csz7x8-radicle-tui-0.6.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-435071-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/cryh6sgd62n01a93jwx3i5pkn1gdxxz1-radicle-node-1.3.0 \
  /nix/store/jl654prgavsfikyiqjgjiiq1pn6x2glb-radicle-node-1.3.0-basic-test \
  /nix/store/ns5jipb57xj46ln1498izsdjcgnbli5j-config.json \
  /nix/store/9nqs3g85m4pa4y57akg5ny624mrww5s5-config.json \
  /nix/store/r9gp6w90i6i0pf18mzr7q5r713sl37kq-radicle-tui-0.6.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-435071-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/kih8pvcr9g9dlbs6624rmjdbkpb8q5zb-radicle-node-1.3.0 \
  /nix/store/9j71nfsgzszr4r5xmwbrz3l8p2biakjv-radicle-node-1.3.0-basic-test \
  /nix/store/bnrwh61k00sx599vz7afd9xd7siyribj-config.json \
  /nix/store/42q5j9za76jfip6v1qar65h0lsymz491-radicle-tui-0.6.0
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

  :x: 1 package still failing to build (also failed on master):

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

  :x: 1 package still failing to build (also failed on master):

- radicle-node.tests.nixos-build.checkConfig-success

  :white_check_mark: 4 packages built:

- radicle-node
- radicle-node.tests.basic
- radicle-node.tests.nixos-build.checkConfig-failure
- radicle-tui

  :grey_question: 1 package not supported by the current system:

- radicle-node.tests.nixos-run
