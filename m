From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] radicle-ci-broker: init at 0.21.0, radicle-native-ci: init at 0.11.1
Date: Tue, 26 Aug 2025 23:09:55 +0000
Message-ID: <436583.c3226015971@nixpkgs.nixlore.dev>
In-Reply-To: <436583@nixpkgs.nixlore.dev>
References: <436583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436583#issuecomment-3226015971
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 436583 -a nixosTests.radicle-ci-broker`
Commit: [`1c5fabe347df854875046dc7dd986ba4e5a0263f`](https://github.com/NixOS/nixpkgs/commit/1c5fabe347df854875046dc7dd986ba4e5a0263f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1c5fabe347df854875046dc7dd986ba4e5a0263f..pull/436583/head))
Merge: [`312082e9474f1cfa2391d4384f77a23cf79718d6`](https://github.com/NixOS/nixpkgs/commit/312082e9474f1cfa2391d4384f77a23cf79718d6)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17252128567

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-436583-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/8zc9i2fbwaxpkz2gwvjn2lvprskwigs9-vm-test-run-radicle-ci-broker \
  /nix/store/p8icyj0cg9gqjccjwhjv6gnlmxnzcsv8-radicle-ci-broker-0.19.1 \
  /nix/store/cpkh3fcwyn5n27w3kfignwwlq56c18dy-radicle-native-ci-0.11.1 \
  /nix/store/d6y08ar4mf2q8nj5rf2xsbadr7acnmkm-vm-test-run-docker-tools-nix-shell \
  /nix/store/lcvksm55fs8v4d8chm522ggffv3yx26i-vm-test-run-testers-lychee-link-check-run \
  /nix/store/yxcmp9fhzbkb9wx8qs308qnb2q4zjdfs-vm-test-run-nixosTest-test \
  /nix/store/w6b2ysry39rgmrymm57wd27a1g5mr532-vm-test-run-runNixOSTest-test \
  /nix/store/4kksr27d92wa9ghiliji2nk85qpgknr8-vm-test-run-nixpkgs-trivial-builders-references
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-436583-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/56xddp9j07d8am1c90v6lpjn1ylf8lg0-radicle-ci-broker-0.19.1 \
  /nix/store/s2lrjcsibfm213iqliqd3j83draypkyc-radicle-native-ci-0.11.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-436583-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/w2xndh0p304g2v9lp0mzk6kyv600sl7w-radicle-ci-broker-0.19.1 \
  /nix/store/jx2hfq6hg5pilbh1i739rhf0kanjq01n-radicle-native-ci-0.11.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-436583-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/gyi6pj6qgz52szyjxd6nln439bzbj06n-radicle-ci-broker-0.19.1 \
  /nix/store/rp2bgg0hjzhdd3fgqc2qp2xq6vvn3ipx-radicle-native-ci-0.11.1
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 test built:

- nixosTests.radicle-ci-broker

  :white_check_mark: 7 packages built:

- radicle-ci-broker
- radicle-native-ci
- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 2 packages built:

- radicle-ci-broker
- radicle-native-ci

  :grey_question: 6 packages not supported by the current system:

- nixosTests.radicle-ci-broker
- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references

---
### `x86_64-darwin` (sandbox = false)

  :white_check_mark: 2 packages built:

- radicle-ci-broker
- radicle-native-ci

  :grey_question: 2 packages not supported by the current system:

- darwin.linux-builder (darwin.linux-builder-x86_64)
- nixosTests.radicle-ci-broker

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 2 packages built:

- radicle-ci-broker
- radicle-native-ci

  :grey_question: 3 packages not supported by the current system:

- darwin.linux-builder
- darwin.linux-builder-x86_64
- nixosTests.radicle-ci-broker
