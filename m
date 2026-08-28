From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radicle-node{,-unstable}: 1.10.1 -> 1.10.2
Date: Fri, 28 Aug 2026 21:12:12 +0000
Message-ID: <557466.c5457809271@nixpkgs.nixlore.dev>
In-Reply-To: <557466@nixpkgs.nixlore.dev>
References: <557466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557466#issuecomment-5457809271
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`68950db`](https://github.com/Defelo/nixpkgs-review-gha/commit/68950db703497056a47fa6b7fd7e54238638ca3f))

Command: `nixpkgs-review pr 557466 -a radicle-node.tests -a radicle-node-unstable.tests`
Commit: [`738c90e975a9f7aceda8f276905c45094e237289`](https://github.com/NixOS/nixpkgs/commit/738c90e975a9f7aceda8f276905c45094e237289) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/738c90e975a9f7aceda8f276905c45094e237289..pull/557466/head))
Merge: [`23f48a69e34c6ee7fce1af62c5e0571b0c2521bf`](https://github.com/NixOS/nixpkgs/commit/23f48a69e34c6ee7fce1af62c5e0571b0c2521bf)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/33199651937/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ia5s40p0s4nfqh85b5dw3zvb2rj4mmwj-radicle-native-ci-0.14.0 \
  /nix/store/qj2kjsqbcg593q370m4mlvczw1gja6am-vm-test-run-radicle-ci-broker \
  /nix/store/rnqk04ql0h8s0l91iv466zbw9xlcnlz0-radicle-job-0.6.0 \
  /nix/store/8m3rnhqzw7bkxffgdld4jkhxgw7dkwih-radicle-tui-0.7.0 \
  /nix/store/pjwcxc0r6xaqjps6yy80nf4jv7af3mza-radicle-node-1.10.2 \
  /nix/store/px73jf2dcng4yilhkszpvlny3282fd26-radicle-node-basic-test \
  /nix/store/rn1nj8y1096vdmxr08xi6i2nil01izy0-radicle-ci-broker-0.31.0 \
  /nix/store/v09nngw23bfhv4ya6jbz8jhppbdcywrd-vm-test-run-radicle \
  /nix/store/limblq001j55l1cfjm3kxkfjnwraxr3i-radicle-desktop-0.15.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/mkc4vc0qxyqfsky66hmj1xncvrjwmab3-radicle-ci-broker-0.31.0 \
  /nix/store/sdy52zixy92yvz8l50mlypcln4n1amla-radicle-node-basic-test \
  /nix/store/nms3kjwhrk5f3wpz3ca2d1cl9nc5qbxc-radicle-native-ci-0.14.0 \
  /nix/store/pp662hah5hdik2vn329xhbfjnfzi7hx2-radicle-tui-0.7.0 \
  /nix/store/sy1hwc43jbr83z6k2m4f6igw0vs1xrn2-radicle-node-1.10.2 \
  /nix/store/8b28hfgqqn9k7pm0lj60kj4i3cfqs7b4-radicle-job-0.6.0 \
  /nix/store/839hd2sm0hd0d7cvk2j6d7l4s742msji-radicle-desktop-0.15.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ys73ny6d0kisw440gsajsk8y3spj1a7g-radicle-ci-broker-0.31.0 \
  /nix/store/acd5hi7n3898wvzsiqhhbkwkr4a7h7wy-radicle-native-ci-0.14.0 \
  /nix/store/hjz1mkxl10nax111rmb7yizfyskmr725-radicle-node-1.10.2 \
  /nix/store/37lcahn4ydiv36izch66yn6fnmjx56hj-radicle-job-0.6.0 \
  /nix/store/79vl6l8cj3z0lj7mdxdxyfdkd064jpza-radicle-tui-0.7.0 \
  /nix/store/ybja28s89x14l52mfp13w10bliz11yz2-radicle-node-basic-test \
  /nix/store/szqn9n3ma1p96xwrzf0sdnn4vixpb33c-radicle-desktop-0.15.0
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
