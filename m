From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [25.11] radicle-node{,-unstable}: 1.8.0 -> 1.9.0
Date: Wed, 20 May 2026 10:43:14 +0000
Message-ID: <522186.c4497530074@nixpkgs.nixlore.dev>
In-Reply-To: <522186@nixpkgs.nixlore.dev>
References: <522186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522186#issuecomment-4497530074
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#522186](https://github.com/NixOS/nixpkgs/pull/522186)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 522186 -a nixosTests.radicle-ci-broker -a radicle-node.tests -a radicle-node-unstable.tests`
Commit: [`0340bf5d18b38ee956514c3584783c66eef806f6`](https://github.com/NixOS/nixpkgs/commit/0340bf5d18b38ee956514c3584783c66eef806f6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0340bf5d18b38ee956514c3584783c66eef806f6..pull/522186/head))
Merge: [`c95aabfb5507a1601ed5a8e4bdbebfd61985fdb7`](https://github.com/NixOS/nixpkgs/commit/c95aabfb5507a1601ed5a8e4bdbebfd61985fdb7)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/26152639902

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-522186-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1fpahyjhcsmam6n4harjp4h5wdvjna5c-vm-test-run-radicle-ci-broker \
  /nix/store/dqg1vmv8wrgsb7h397xqka4wwnikayy2-radicle-ci-broker-0.27.0 \
  /nix/store/3zk5chwyblxz59sq02qvfsb3y32a2sx7-radicle-desktop-0.10.0 \
  /nix/store/0xi5iimn6659c1w87kd1hi6bkzs3zg4d-radicle-job-0.6.0 \
  /nix/store/c22226pz3ylv9r7yfznzy9gfp4mwhg1q-radicle-native-ci-0.14.0 \
  /nix/store/gv1m8j2mbfsid4rsslmvfr7yjpdsd1zl-radicle-node-1.9.0 \
  /nix/store/jx0gbqyxfzrsjpg1i29pzyir7daz866w-radicle-node-basic-test \
  /nix/store/9kvrv63pd87yhyxrr0aa1vcvq5p67klk-vm-test-run-radicle \
  /nix/store/z45wpc24kqd9ccqzdm2v82z3w9qc5bkm-radicle-tui-0.7.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-522186-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/58vjwpx53zkggzd786ybcxal22zhg26i-radicle-ci-broker-0.27.0 \
  /nix/store/pzmhk4p93l96lncy4lfj62i3cskid1ga-radicle-desktop-0.10.0 \
  /nix/store/cqhmkfy1ykw4rpqr0c5736a1sgkmzm67-radicle-job-0.6.0 \
  /nix/store/vahv8wkcj677i9qs1k5ni6mlbr3s1wir-radicle-native-ci-0.14.0 \
  /nix/store/s4gaj2nvbsb1h915dr4l3vqjmincnv8m-radicle-node-1.9.0 \
  /nix/store/vcks3sg90xw8vwmhdjf45cpa4p96l6la-radicle-node-basic-test \
  /nix/store/sayxvpj53ad0gmzyq1rpqlsb68b2b1di-radicle-tui-0.7.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-522186-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9asmx7h1cb2c4qn96vqxl7pgjxllfipq-radicle-ci-broker-0.27.0 \
  /nix/store/qh5r06gasz37wdbzmpg2kpnwb1xmj6fl-radicle-job-0.6.0 \
  /nix/store/3y1kqy6ykpg27sgza6y1bvkx7fjnmm8z-radicle-native-ci-0.14.0 \
  /nix/store/gigncv466l94fzxda42rmgyqkcncvshf-radicle-node-1.9.0 \
  /nix/store/vd4v81ipfy0f7bhyz0rfqrikajiqihrm-radicle-node-basic-test \
  /nix/store/iz7xa24ig3mpk4s3h2hlf23ws0rw167x-radicle-tui-0.7.0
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

  :white_check_mark: 6 packages built:

- radicle-ci-broker
- radicle-job
- radicle-native-ci
- radicle-node (radicle-node-unstable)
- radicle-node.tests.basic (radicle-node-unstable.tests.basic)
- radicle-tui

  :grey_question: 3 packages not supported by the current system:

- nixosTests.radicle-ci-broker
- radicle-node.tests.ci-broker (radicle-node-unstable.tests.ci-broker)
- radicle-node.tests.nixos-run (radicle-node-unstable.tests.nixos-run)
