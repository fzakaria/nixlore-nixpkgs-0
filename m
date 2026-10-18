From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zls_0_17: init at 0.17.0; zig, zls: default to 0.17
Date: Sun, 18 Oct 2026 21:45:04 +0000
Message-ID: <575750.c6255525050@nixpkgs.nixlore.dev>
In-Reply-To: <575750@nixpkgs.nixlore.dev>
References: <575750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575750#issuecomment-6255525050
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`9d6f106`](https://github.com/Defelo/nixpkgs-review-gha/commit/9d6f106d4d71055be36c9a54bcb9e326e632a931))

Command: `nixpkgs-review pr 575750 --tests`
Commit: [`c22d127b5940ddceb02e302210bb06efbea51ed9`](https://github.com/NixOS/nixpkgs/commit/c22d127b5940ddceb02e302210bb06efbea51ed9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c22d127b5940ddceb02e302210bb06efbea51ed9..pull/575750/head))
Merge: [`70e29b339c727c0663c31608b9ec1a89cfa7147a`](https://github.com/NixOS/nixpkgs/commit/70e29b339c727c0663c31608b9ec1a89cfa7147a)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/39166115071/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/wg6i60a4p5f0ddfjjb28c05vv3yvzb3i-ocaml5.5.1-kapla-0.4.0 \
  /nix/store/zjc4z0cfgk9vldqbrl8d7v8lh7wjz63k-ocaml5.5.1-eris-1.0.0-unstable-2026-09-30 \
  /nix/store/xqp6qnr8mjvcm6z6qz8cgyy3lw3hgj5x-inputDerivation-impossible-to-build-package \
  /nix/store/bd2a5imw5ic05dmnhf4n0aj0w4lm13h0-stdenv-linux \
  /nix/store/6g5k2fdhql38s5lmqmp9jmwkjcjvycvb-ocaml5.4.1-owi-0.2-unstable-2026-05-22 \
  /nix/store/r3w5wxaxjl6wvfmczcb62njpc19yzr47-inputDerivation-impossible-to-build-package-x86_64-unknown-linux-gnu \
  /nix/store/rm494d5ga6qwr4k9ndm9i8i44z34z91a-stdenv-test-succeedOnFailure \
  /nix/store/9vnnzvxpcm46gp3064q62ipjylnbx4nx-stdenv-linux \
  /nix/store/py1c6gbgjmb41bs5yackrh1pv7wg5xxi-stdenv-test-succeedOnFailure-x86_64-unknown-linux-gnu \
  /nix/store/i2dl5x596hl2c8bw66yli5p7vp9xc7a5-vm-test-run-kapla \
  /nix/store/2dqsnwl2qi5h7my55sa6kpgg5l0l51a2-cargo-zigbuild-0.23.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/04p8j14b0p2zskw7y3p7gnjy5q91a43l-inputDerivation-impossible-to-build-package-aarch64-unknown-linux-gnu \
  /nix/store/8gd99phpig4xsdblcknzz6y029krhhjp-ocaml5.4.1-owi-0.2-unstable-2026-05-22 \
  /nix/store/v8svv3i8k1gcf7sxapa83f0frndzfp5r-stdenv-test-succeedOnFailure-aarch64-unknown-linux-gnu \
  /nix/store/qaq7n2rixiq37wy6mrr063ckv3jzv637-stdenv-test-succeedOnFailure \
  /nix/store/20f1wg9ab47ggyjcwpyq72hzl7a9pph0-ocaml5.5.1-kapla-0.4.0 \
  /nix/store/hmva0pwxk7ski1wnp94yj7pm53d394r8-ocaml5.5.1-eris-1.0.0-unstable-2026-09-30 \
  /nix/store/i7c9jv4lf1i70291v9mshapzlyp2x5my-inputDerivation-impossible-to-build-package \
  /nix/store/k3s8dw36j6fzklnjlx00y7s65isj7ib1-stdenv-linux \
  /nix/store/6cv24ifyb3ypij245shrallcmv9hhfln-cargo-zigbuild-0.23.4 \
  /nix/store/2lx7ii6x324s8xzsw1hczlf66jxg74pj-stdenv-linux
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/b58cbmldvq9q8fww55zlqanjzkc20mfy-cargo-lambda-1.9.2 \
  /nix/store/bayvamnn0mw1mkcm4ylynimaiyajm9fl-zls-0.17.0 \
  /nix/store/4qshglrdji4dj23vjb9lkcm44yx053vv-stdenv-darwin \
  /nix/store/iqg949igxw1s9p9wrc54b7bw1q3z9vy4-inputDerivation-impossible-to-build-package \
  /nix/store/gmy0xzbdng5n9cwwv19j0481j1y0j23f-ocaml5.5.1-eris-1.0.0-unstable-2026-09-30 \
  /nix/store/j6g7590s15hnf0s6a1qz8nn1ma109nqr-ocaml5.5.1-kapla-0.4.0 \
  /nix/store/5nw9kza9njvklp0gyszshacm7v2824jz-cargo-zigbuild-0.23.4 \
  /nix/store/vcibm9p76vmy1ysapix3qp5vspjwbwp7-stdenv-test-succeedOnFailure
```
---
### `x86_64-linux`
:x: 12 packages failed to build:

- aroccPackages.latest-unwrapped
- arocc (aroccPackages.latest)
- aroccStdenv
- aroccStdenv.tests.succeedOnFailure
- aroccStdenv.tests.inputDerivationRequiredSystemFeatures
- cargo-lambda
- owi.tests.owi
- pkgsArocc.stdenv
- pkgsArocc.stdenv.tests.inputDerivationRequiredSystemFeatures
- pkgsArocc.stdenv.tests.succeedOnFailure
- zls (zls_0_17)
- vimPlugins.fff-nvim
:white_check_mark: 5 tests built:

- ocamlPackages.kapla.tests.kapla (ocamlPackages_latest.kapla.tests.kapla)
- pkgsZig.stdenv.tests.succeedOnFailure
- zigStdenv.tests.inputDerivationRequiredSystemFeatures
- zigStdenv.tests.succeedOnFailure
- pkgsZig.stdenv.tests.inputDerivationRequiredSystemFeatures
:white_check_mark: 6 packages built:

- cargo-zigbuild
- ocamlPackages.eris (ocamlPackages_latest.eris)
- ocamlPackages.kapla (ocamlPackages_latest.kapla)
- owi
- pkgsZig.stdenv
- zigStdenv

---
### `aarch64-linux`
:x: 12 packages failed to build:

- aroccPackages.latest-unwrapped
- arocc (aroccPackages.latest)
- aroccStdenv
- aroccStdenv.tests.succeedOnFailure
- aroccStdenv.tests.inputDerivationRequiredSystemFeatures
- cargo-lambda
- owi.tests.owi
- pkgsArocc.stdenv
- pkgsArocc.stdenv.tests.inputDerivationRequiredSystemFeatures
- pkgsArocc.stdenv.tests.succeedOnFailure
- vimPlugins.fff-nvim
- zls (zls_0_17)
:white_check_mark: 4 tests built:

- pkgsZig.stdenv.tests.inputDerivationRequiredSystemFeatures
- pkgsZig.stdenv.tests.succeedOnFailure
- zigStdenv.tests.inputDerivationRequiredSystemFeatures
- zigStdenv.tests.succeedOnFailure
:white_check_mark: 6 packages built:

- cargo-zigbuild
- ocamlPackages.eris (ocamlPackages_latest.eris)
- ocamlPackages.kapla (ocamlPackages_latest.kapla)
- owi
- pkgsZig.stdenv
- zigStdenv
:grey_question: 1 package not supported on this runner:

- ocamlPackages.kapla.tests.kapla (ocamlPackages_latest.kapla.tests.kapla)

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 6 packages failed to build:

- arocc (aroccPackages.latest)
- aroccPackages.latest-unwrapped
- aroccStdenv
- aroccStdenv.tests.inputDerivationRequiredSystemFeatures
- aroccStdenv.tests.succeedOnFailure
- vimPlugins.fff-nvim
:white_check_mark: 2 tests built:

- zigStdenv.tests.inputDerivationRequiredSystemFeatures
- zigStdenv.tests.succeedOnFailure
:white_check_mark: 6 packages built:

- cargo-lambda
- cargo-zigbuild
- ocamlPackages.eris (ocamlPackages_latest.eris)
- ocamlPackages.kapla (ocamlPackages_latest.kapla)
- zigStdenv
- zls (zls_0_17)
:grey_question: 1 package not supported on this runner:

- ocamlPackages.kapla.tests.kapla (ocamlPackages_latest.kapla.tests.kapla)
