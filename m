From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] yarn-berry: 4.13.0 -> 4.14.1
Date: Wed, 29 Apr 2026 21:50:56 +0000
Message-ID: <513745.c4347801795@nixpkgs.nixlore.dev>
In-Reply-To: <513745@nixpkgs.nixlore.dev>
References: <513745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513745#issuecomment-4347801795
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513745 -p tilt -p uppy-companion -p vultisig-cli -p home-assistant-custom-lovelace-modules.advanced-camera-card -p home-assistant-custom-lovelace-modules.horizon-card -p python3Packages.locust.webui`
Commit: [`787490f0408fa31fd7ffd79bec6b8b1cc489d6d5`](https://github.com/NixOS/nixpkgs/commit/787490f0408fa31fd7ffd79bec6b8b1cc489d6d5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/787490f0408fa31fd7ffd79bec6b8b1cc489d6d5..pull/513745/head))
Merge: [`a3dbbd779dbdd453bd6433f917aae186584b7c98`](https://github.com/NixOS/nixpkgs/commit/a3dbbd779dbdd453bd6433f917aae186584b7c98)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/25126506136

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513745-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/bdyb8a36ljayi4a42dv6xya1ybqiqwn8-advanced-camera-card-7.27.4 \
  /nix/store/xplxdb658bqbrl8pfv250fnqjhsvjd28-horizon-card-1.4.0 \
  /nix/store/c5crfl8saz4fj0cmlk2baw0p8fpd3z2y-locust-ui-2.43.1 \
  /nix/store/nypdz4sgfk9hwfnrrb5958rz1dal6y69-tilt-0.37.0 \
  /nix/store/0ixa96pyq2y1ps8f66a7jrx1kncbh20h-uppy-companion-6.2.0 \
  /nix/store/xcs8nq30vdwj7dwmcc8r3lhhpw0a3rmw-vultisig-cli-0.12.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513745-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/9njw74ha9wh648ivwsg59c66lwckyf1g-advanced-camera-card-7.27.4 \
  /nix/store/xqq1p6900nfhy0n3i9f2id7j1id62iqx-horizon-card-1.4.0 \
  /nix/store/lzhb5plf4dcmbpaam821n42vii96ymhh-locust-ui-2.43.1 \
  /nix/store/j7b1a3dm3ld2qm385hgf46i358k36c2p-tilt-0.37.0 \
  /nix/store/h85rzmxfs1d9wi3y208qixq48rqma0yg-uppy-companion-6.2.0 \
  /nix/store/s5lfnn0n283m0mi07qlysggcvd2i21b1-vultisig-cli-0.12.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513745-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/j5lfg12sanv62yb7gpzlwfxym0ha0l0a-advanced-camera-card-7.27.4 \
  /nix/store/bw8s8f7ap3b03w55m8l7cl6s2wl2cw7q-horizon-card-1.4.0 \
  /nix/store/0npfg6wp565kanrsjsr709jsd7icgj2b-locust-ui-2.43.1 \
  /nix/store/ch22gla337mgfp0l2dlhbvy40vsksfjf-tilt-0.37.0 \
  /nix/store/k270qb4s5hhdlqdi61i0csvcnp3l934v-vultisig-cli-0.12.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513745-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/dyzdvm99s6xc2v70y80cyygam6yin391-advanced-camera-card-7.27.4 \
  /nix/store/chfzfbqykds8xpfwiky515n2rd6mdacf-horizon-card-1.4.0 \
  /nix/store/0m8fw0amrjidbxajz7c98m3zp93hvl8z-locust-ui-2.43.1 \
  /nix/store/mcq2adkhpam8w10lrkkjg441vji8yv56-tilt-0.37.0 \
  /nix/store/ca2dzjkcy2x7qnbsybcwy4y40312gwaw-vultisig-cli-0.12.0
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- home-assistant-custom-lovelace-modules.advanced-camera-card
- home-assistant-custom-lovelace-modules.horizon-card
- python3Packages.locust.webui
- tilt
- uppy-companion
- vultisig-cli

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- home-assistant-custom-lovelace-modules.advanced-camera-card
- home-assistant-custom-lovelace-modules.horizon-card
- python3Packages.locust.webui
- tilt
- uppy-companion
- vultisig-cli

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 5 packages built:

- home-assistant-custom-lovelace-modules.advanced-camera-card
- home-assistant-custom-lovelace-modules.horizon-card
- python3Packages.locust.webui
- tilt
- vultisig-cli

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 5 packages built:

- home-assistant-custom-lovelace-modules.advanced-camera-card
- home-assistant-custom-lovelace-modules.horizon-card
- python3Packages.locust.webui
- tilt
- vultisig-cli
