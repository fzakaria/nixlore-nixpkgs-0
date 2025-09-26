From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] radicle-ci-broker: init at 0.21.0, radicle-native-ci: init at 0.11.1
Date: Fri, 26 Sep 2025 19:00:55 +0000
Message-ID: <436583.c3340078071@nixpkgs.nixlore.dev>
In-Reply-To: <436583@nixpkgs.nixlore.dev>
References: <436583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436583#issuecomment-3340078071
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 436583 -a nixosTests.radicle-ci-broker`
Commit: [`0c023423fc038ed4ce6a674baa58d24d48c3711a`](https://github.com/NixOS/nixpkgs/commit/0c023423fc038ed4ce6a674baa58d24d48c3711a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0c023423fc038ed4ce6a674baa58d24d48c3711a..pull/436583/head))
Merge: [`f36631e660f239522af6c66950f6709bc1981097`](https://github.com/NixOS/nixpkgs/commit/f36631e660f239522af6c66950f6709bc1981097)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/18045561404

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-436583-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ybbm2m8wdnkrvpj8cvb8zs2rsrkq2sb2-radicle-ci-broker-0.21.0 \
  /nix/store/4vfzph0v32fas99lhwg1avvvcppp927i-radicle-native-ci-0.11.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-436583-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/14vbah1ay2i682jckijj009b2d81z05f-radicle-ci-broker-0.21.0 \
  /nix/store/yj3lba1vn1ng67zfvzf3989wqcvb3dzk-radicle-native-ci-0.11.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-436583-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/icmvg6bq47dhw2s5dsq7phc1p2ylzgs0-radicle-ci-broker-0.21.0 \
  /nix/store/c925651kfsb2z17g34psq2jbqn32ry77-radicle-native-ci-0.11.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-436583-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/c3z8z8771gnkljw50ivvfz861mn118m2-radicle-ci-broker-0.21.0 \
  /nix/store/vh2p24rdp24j7k23s783sccna390k2jd-radicle-native-ci-0.11.1
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- nixosTests.radicle-ci-broker

  :white_check_mark: 2 packages built:

- radicle-ci-broker
- radicle-native-ci

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 2 packages built:

- radicle-ci-broker
- radicle-native-ci

  :grey_question: 1 package not supported by the current system:

- nixosTests.radicle-ci-broker

---
### `x86_64-darwin` (sandbox = false)

  :white_check_mark: 2 packages built:

- radicle-ci-broker
- radicle-native-ci

  :grey_question: 1 package not supported by the current system:

- nixosTests.radicle-ci-broker

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 2 packages built:

- radicle-ci-broker
- radicle-native-ci

  :grey_question: 1 package not supported by the current system:

- nixosTests.radicle-ci-broker
