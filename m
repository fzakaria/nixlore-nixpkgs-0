From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftPackages.swift-collections: add rpaths to support backdeployment
Date: Wed, 30 Sep 2026 21:53:07 +0000
Message-ID: <568774.c5920375403@nixpkgs.nixlore.dev>
In-Reply-To: <568774@nixpkgs.nixlore.dev>
References: <568774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568774#issuecomment-5920375403
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a0a3a8d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a0a3a8d4d39bb1d3194f269c61a9b7e3ef2e8bb9))

Command: `nixpkgs-review pr 568774`
Commit: [`a6e9ce3304fd708c7021d8a9b677e1ed784e0fe1`](https://github.com/NixOS/nixpkgs/commit/a6e9ce3304fd708c7021d8a9b677e1ed784e0fe1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a6e9ce3304fd708c7021d8a9b677e1ed784e0fe1..pull/568774/head))
Merge: [`bc8d39ae14c97fa9602b6ead29e419f74c71d6ff`](https://github.com/NixOS/nixpkgs/commit/bc8d39ae14c97fa9602b6ead29e419f74c71d6ff)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/36772932858/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/5yvisd3vks9yb6asplgcpsv934yv0nxb-xcodegen-2.44.1 \
  /nix/store/jbyhq7ja1lb6ybzvgyrlk4mzyfv5j01r-swiftformat-0.63.0 \
  /nix/store/wab37ma8vcxls3vjpg5fg5b4j2f3xhkn-dockutil-3.1.3 \
  /nix/store/nfa6l1xpqbrjzpdp331x879i2phidqir-autokbisw-2.0.1 \
  /nix/store/0k903k1rzigmd0gyk28v0phha9pplqp4-swiftpm-6.2.4 \
  /nix/store/zfxqz8dc7dwb65p4sy3g307pji8f944p-swift-docc-6.2.4 \
  /nix/store/xg5k3qiyj0mrlgh095qsv4df4qyjmysc-dark-mode-notify-0-unstable-2022-07-18 \
  /nix/store/65hmc6kyxghl30i3vxsyvw6wq55z5sbf-pam-watchid-2-unstable-2024-12-24 \
  /nix/store/rfdap4l9amhl49xflv09a2phac970p3f-xcodes-1.6.2 \
  /nix/store/8qy12jhigib4igc45rrjvkccrp30z24z-needle-0.24.0 \
  /nix/store/pqj5p9yj7q37jgxmp9jmwqk864lfm5m9-swift-collections-1.6.0-dev \
  /nix/store/8b5cfxxhacilf34dxjs3yr6ynfjgyk2v-desktoppr-0.5 \
  /nix/store/yqqnqv4i7fmqyx4xbd9cqmyd2r8qk0sf-protoc-gen-swift-1.34.1 \
  /nix/store/yqynqgday2bh75lg1fg1mhbjp8aiprks-swiftpm-6.2.4-dev \
  /nix/store/6v48i1dkc2hjsmmyaz287dwjm0cn0s5l-swift-collections-1.6.0 \
  /nix/store/l7488rkc2d0biz3921sbif5dyzg2mw28-age-plugin-se-0.2.1 \
  /nix/store/mg2p1zq9r75q9p43dqiyp7y848h1z8mp-swift-format-6.2.4 \
  /nix/store/mb2dzq50vzyqhabwg2059wvaclwfpj13-sentry-cli-2.58.2 \
  /nix/store/8cz4glbmr4wkckc4q7bppqjrbkwh18p1-cgtcalc-0-unstable-2025-10-11 \
  /nix/store/hhwyldbsnawl5csf13ksf4hccwh6xwq9-airdrop-cli-0-unstable-2025-07-14 \
  /nix/store/ra44d2kc65yjhkgra2z6mab6bc7j95f4-sourcekit-lsp-6.2.4 \
  /nix/store/pfv9dgj5m427x7wdfim6aym4szkx9g2r-swiftly-1.1.3
```
---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 20 packages built:

- age-plugin-se
- airdrop-cli
- autokbisw
- cgtcalc
- dark-mode-notify
- desktoppr
- dockutil
- needle
- pam-watchid
- protoc-gen-swift
- sentry-cli
- sourcekit-lsp (swiftPackages.sourcekit-lsp)
- swift-format (swiftPackages.swift-format)
- swiftPackages.swift-collections
- swiftPackages.swift-docc
- swiftPackages.swiftly
- swiftpm (swiftPackages.swiftpm)
- swiftformat
- xcodegen
- xcodes
