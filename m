From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radicle-node{,-unstable}: 1.9.0 -> 1.9.1
Date: Thu, 21 May 2026 17:00:40 +0000
Message-ID: <522697.c4510607112@nixpkgs.nixlore.dev>
In-Reply-To: <522697@nixpkgs.nixlore.dev>
References: <522697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522697#issuecomment-4510607112
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 522697 -a nixosTests.radicle-ci-broker -a radicle-node.tests -a radicle-node-unstable.tests`
Commit: [`cd3470e97cf54b53085ea53cdd806d248ae9a2f4`](https://github.com/NixOS/nixpkgs/commit/cd3470e97cf54b53085ea53cdd806d248ae9a2f4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cd3470e97cf54b53085ea53cdd806d248ae9a2f4..pull/522697/head))
Merge: [`0e490f1274709641960c8a6f737faf1708a3ae15`](https://github.com/NixOS/nixpkgs/commit/0e490f1274709641960c8a6f737faf1708a3ae15)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/26236536131

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-522697-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/7wabsjfqvpgz0rnmsfbblggg1vj4slh0-vm-test-run-radicle-ci-broker \
  /nix/store/kcnc9zwbjg41lnbc7f16w02is87gcg99-radicle-ci-broker-0.28.0 \
  /nix/store/mhr5aad2pa0zqz5z4kzw7bgzb1c9sl1z-radicle-desktop-0.10.0 \
  /nix/store/5c1zk1xjd3xwvpvhd19v4zylyw6m8l0b-radicle-job-0.6.0 \
  /nix/store/yrgphnj3xci1bzv3jyxkkx34395dk8zg-radicle-native-ci-0.14.0 \
  /nix/store/5q8nxd76b9kpsrgfqy6h18pdv2032jf5-radicle-node-1.9.1 \
  /nix/store/y6vs0r39scypipkfbps9ialxj4qwrwmn-radicle-node-basic-test \
  /nix/store/gvfwmickq4bazf3nmckzfmlknwlrhv63-vm-test-run-radicle \
  /nix/store/49jmgdf26j3mbn1j3x80ldxvb8m122xm-radicle-tui-0.7.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-522697-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1laya7xf8xmsn89icr9qi046d1wwr3p3-radicle-ci-broker-0.28.0 \
  /nix/store/pj8rvc030ri4ixcij3fhj7m8ibk3bswv-radicle-desktop-0.10.0 \
  /nix/store/c93qs8cjy5k5rq86iv4yq1rjkywaqsdv-radicle-job-0.6.0 \
  /nix/store/1a1zvfqfipnjf5sfgp26dgb64s54xmpd-radicle-native-ci-0.14.0 \
  /nix/store/vjp2kjm1wwaplgv9x2ij2yj37bn1b6d9-radicle-node-1.9.1 \
  /nix/store/3nmsz1xb5xny1s7nmxjvh4vfn4iqi2fm-radicle-node-basic-test \
  /nix/store/0rhcjn9jbjwz8a30sqrf18y4mbkbs4fl-radicle-tui-0.7.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-522697-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/v0ah284gbd46knjjphr2cr04n79cx6m1-radicle-ci-broker-0.28.0 \
  /nix/store/vg4j51vrpaagn1f37pvxc8fn8q34y3bv-radicle-desktop-0.10.0 \
  /nix/store/40nckzy94pn5x8kak0i0adl3bgqkyp5j-radicle-job-0.6.0 \
  /nix/store/98czddwjz5s0844a0x7w0rrgs88adwl2-radicle-native-ci-0.14.0 \
  /nix/store/d4ms8khgks43i3w1bm6f3lj8prk1h0d6-radicle-node-1.9.1 \
  /nix/store/ixjn82x3njwpps6il2ndlraaqszckv8z-radicle-node-basic-test \
  /nix/store/2kfgxqlxh6lfji2ijc284b15bd32dgkf-radicle-tui-0.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- nixosTests.radicle-ci-broker (radicle-node-unstable.tests.ci-broker, radicle-node.tests.ci-broker)

  :white_check_mark: 8 packages built:

- radicle-ci-broker
- radicle-desktop
- radicle-job
- radicle-native-ci
- radicle-node (radicle-node-unstable)
- radicle-node.tests.basic (radicle-node-unstable.tests.basic)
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

  :grey_question: 2 packages not supported by the current system:

- nixosTests.radicle-ci-broker (radicle-node-unstable.tests.ci-broker, radicle-node.tests.ci-broker)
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

  :grey_question: 3 packages not supported by the current system:

- nixosTests.radicle-ci-broker
- radicle-node.tests.ci-broker (radicle-node-unstable.tests.ci-broker)
- radicle-node.tests.nixos-run (radicle-node-unstable.tests.nixos-run)
