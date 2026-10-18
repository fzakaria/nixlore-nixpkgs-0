From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zls_0_17: init at 0.17.0; zig, zls: default to 0.17
Date: Sun, 18 Oct 2026 22:45:49 +0000
Message-ID: <575750.c6256108081@nixpkgs.nixlore.dev>
In-Reply-To: <575750@nixpkgs.nixlore.dev>
References: <575750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575750#issuecomment-6256108081
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`6322252`](https://github.com/Defelo/nixpkgs-review-gha/commit/6322252741cf0fdf329f5aba959f38a402101a4c))

Command: `nixpkgs-review pr 575750 --tests`
Commit: [`ab963cd4619cb3d5fff3f73e0e8e00fd99a3a3e7`](https://github.com/NixOS/nixpkgs/commit/ab963cd4619cb3d5fff3f73e0e8e00fd99a3a3e7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ab963cd4619cb3d5fff3f73e0e8e00fd99a3a3e7..pull/575750/head))
Merge: [`d4b798e406a3366cce78dc62cb145f71f98beb6e`](https://github.com/NixOS/nixpkgs/commit/d4b798e406a3366cce78dc62cb145f71f98beb6e)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/39171358345/attempts/1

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
  /nix/store/vj4w8j37m2lncvqkac3yz2bb6lya2drz-zls-0.17.0 \
  /nix/store/zjc4z0cfgk9vldqbrl8d7v8lh7wjz63k-ocaml5.5.1-eris-1.0.0-unstable-2026-09-30 \
  /nix/store/xqp6qnr8mjvcm6z6qz8cgyy3lw3hgj5x-inputDerivation-impossible-to-build-package \
  /nix/store/bd2a5imw5ic05dmnhf4n0aj0w4lm13h0-stdenv-linux \
  /nix/store/qn6pj8kf0yf9li78ygq4ffy1sd46rrjn-cargo-lambda-1.9.2 \
  /nix/store/6g5k2fdhql38s5lmqmp9jmwkjcjvycvb-ocaml5.4.1-owi-0.2-unstable-2026-05-22 \
  /nix/store/nlbvbgahyzmc3hfagqzwmrizh2yzbbir-container-test-run-owi \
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
  /nix/store/92rk93196mdq20cg54xhc88c5bkvqhd2-container-test-run-owi \
  /nix/store/ma46hd3cr12264h4ip5v56hddwzljvdg-cargo-lambda-1.9.2 \
  /nix/store/v8svv3i8k1gcf7sxapa83f0frndzfp5r-stdenv-test-succeedOnFailure-aarch64-unknown-linux-gnu \
  /nix/store/qaq7n2rixiq37wy6mrr063ckv3jzv637-stdenv-test-succeedOnFailure \
  /nix/store/20f1wg9ab47ggyjcwpyq72hzl7a9pph0-ocaml5.5.1-kapla-0.4.0 \
  /nix/store/ahc3r5zlkz4kx74a1sjz4zyqv43x92dn-zls-0.17.0 \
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
:white_check_mark: 6 tests built:

- owi.tests.owi
- pkgsZig.stdenv.tests.inputDerivationRequiredSystemFeatures
- pkgsZig.stdenv.tests.succeedOnFailure
- zigStdenv.tests.inputDerivationRequiredSystemFeatures
- zigStdenv.tests.succeedOnFailure
- ocamlPackages.kapla.tests.kapla (ocamlPackages_latest.kapla.tests.kapla)
:white_check_mark: 8 packages built:

- cargo-lambda
- cargo-zigbuild
- ocamlPackages.eris (ocamlPackages_latest.eris)
- ocamlPackages.kapla (ocamlPackages_latest.kapla)
- owi
- pkgsZig.stdenv
- zigStdenv
- zls (zls_0_17)

---
### `aarch64-linux`
:white_check_mark: 5 tests built:

- owi.tests.owi
- zigStdenv.tests.inputDerivationRequiredSystemFeatures
- zigStdenv.tests.succeedOnFailure
- pkgsZig.stdenv.tests.succeedOnFailure
- pkgsZig.stdenv.tests.inputDerivationRequiredSystemFeatures
:white_check_mark: 8 packages built:

- ocamlPackages.eris (ocamlPackages_latest.eris)
- cargo-zigbuild
- cargo-lambda
- ocamlPackages.kapla (ocamlPackages_latest.kapla)
- owi
- pkgsZig.stdenv
- zigStdenv
- zls (zls_0_17)
:grey_question: 1 package not supported on this runner:

- ocamlPackages.kapla.tests.kapla (ocamlPackages_latest.kapla.tests.kapla)

---
### `aarch64-darwin` (sandbox = relaxed)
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
