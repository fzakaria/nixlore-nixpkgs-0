From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] radicle-node{,-unstable}: 1.10.1 -> 1.10.2
Date: Fri, 28 Aug 2026 22:30:21 +0000
Message-ID: <557521.c5458434233@nixpkgs.nixlore.dev>
In-Reply-To: <557521@nixpkgs.nixlore.dev>
References: <557521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557521#issuecomment-5458434233
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`68950db`](https://github.com/Defelo/nixpkgs-review-gha/commit/68950db703497056a47fa6b7fd7e54238638ca3f))

Command: `nixpkgs-review pr 557521 -a radicle-node.tests -a radicle-node-unstable.tests`
Commit: [`57f65e318576f42d8b15b53f89e76cb17896bf81`](https://github.com/NixOS/nixpkgs/commit/57f65e318576f42d8b15b53f89e76cb17896bf81) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/57f65e318576f42d8b15b53f89e76cb17896bf81..pull/557521/head))
Merge: [`8410e7725dfd4a8681957f26c00625a456b1a62c`](https://github.com/NixOS/nixpkgs/commit/8410e7725dfd4a8681957f26c00625a456b1a62c)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/33213505032/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/93ip703r3inqpc6fvfqmvcv478450s08-radicle-native-ci-0.14.0 \
  /nix/store/xkq9y8kkif3fv0a7hny98vbpcznyqv7d-vm-test-run-radicle-ci-broker \
  /nix/store/k2143843cpjy65a56a278yq401lipicw-radicle-job-0.6.0 \
  /nix/store/7bfxlwpq7hwxh0y02r4ymhccylbsgljp-radicle-tui-0.7.0 \
  /nix/store/89px7ajw9k1p5mxz1dr54k47v92pmka9-radicle-node-1.10.2 \
  /nix/store/dq62vvc6ijc91dv91dcd6gkscrpn1r2n-radicle-node-basic-test \
  /nix/store/xzqlzciny09vnaalk7m5pql6ppaw7gnw-radicle-ci-broker-0.31.0 \
  /nix/store/kn0laaxfigcqvsdip5y23zsa89dm7d0c-vm-test-run-radicle \
  /nix/store/q2j7qs98jc66s4xgx4xaxyvdd2hv0gfg-radicle-desktop-0.15.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/2913il0zwrgvz6v0xiwg8phdm2svqavm-radicle-ci-broker-0.31.0 \
  /nix/store/n72p8r14irznjh1gbcg2cw5rard7sbil-radicle-node-basic-test \
  /nix/store/yg8n9pz3i92d0qw2lrqvzarkm5n24xyq-radicle-native-ci-0.14.0 \
  /nix/store/kfg4z5db1mvjqqxl1sgbdk4g9h1k7saq-radicle-tui-0.7.0 \
  /nix/store/2bjbkfk90n4a3wii86y1frmrzj14sc7h-radicle-node-1.10.2 \
  /nix/store/1g235iydcq4mc9qb07ca2hmw1a9ghbxj-radicle-job-0.6.0 \
  /nix/store/li6v5k2xbl969i76sa8zfxymvzz7lqaf-radicle-desktop-0.15.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6czix4f0dzyhs83xdy24x3z60prcgsyj-radicle-ci-broker-0.31.0 \
  /nix/store/fdz2049b6izyfbl67hl63id77nw5abxw-radicle-native-ci-0.14.0 \
  /nix/store/zjk2kz1hjdxja90k2kv5d5r75m30ncza-radicle-node-1.10.2 \
  /nix/store/38pg3daynj9z9355z37hy1z09d7rf7sa-radicle-job-0.6.0 \
  /nix/store/kgn2216i0j8lrdigf7yb4v5wym4fnypf-radicle-tui-0.7.0 \
  /nix/store/dylq885xi4c2y43yr9v8gc9bfivb1psc-radicle-node-basic-test \
  /nix/store/6mm8gr6g8b5m15g9ymmsv6l7h03xlav8-radicle-desktop-0.15.0
```
---
### `x86_64-linux`
:white_check_mark: 9 packages built:

- radicle-ci-broker
- radicle-desktop
- radicle-job
- radicle-native-ci
- radicle-node (radicle-node-unstable)
- radicle-node.tests.basic (radicle-node-unstable.tests.basic)
- radicle-node.tests.ci-broker (radicle-node-unstable.tests.ci-broker)
- radicle-node.tests.nixos-run (radicle-node-unstable.tests.nixos-run)
- radicle-tui

---
### `aarch64-linux`
:white_check_mark: 7 packages built:

- radicle-ci-broker
- radicle-desktop
- radicle-job
- radicle-native-ci
- radicle-node (radicle-node-unstable)
- radicle-node.tests.basic (radicle-node-unstable.tests.basic)
- radicle-tui
:grey_question: 2 packages not supported on this runner:

- radicle-node.tests.ci-broker (radicle-node-unstable.tests.ci-broker)
- radicle-node.tests.nixos-run (radicle-node-unstable.tests.nixos-run)

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 7 packages built:

- radicle-ci-broker
- radicle-desktop
- radicle-job
- radicle-native-ci
- radicle-node (radicle-node-unstable)
- radicle-node.tests.basic (radicle-node-unstable.tests.basic)
- radicle-tui
:grey_question: 2 packages not supported on this runner:

- radicle-node.tests.ci-broker (radicle-node-unstable.tests.ci-broker)
- radicle-node.tests.nixos-run (radicle-node-unstable.tests.nixos-run)
