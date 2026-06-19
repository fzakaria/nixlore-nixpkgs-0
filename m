From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update patchance 1.1.0 to 1.4.0
Date: Fri, 19 Jun 2026 02:11:43 +0000
Message-ID: <533120.c4747815046@nixpkgs.nixlore.dev>
In-Reply-To: <533120@nixpkgs.nixlore.dev>
References: <533120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533120#issuecomment-4747815046
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 533120`
Commit: [`5061104fc741df420aca83cce3ea92eea95b6d23`](https://github.com/NixOS/nixpkgs/commit/5061104fc741df420aca83cce3ea92eea95b6d23) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5061104fc741df420aca83cce3ea92eea95b6d23..pull/533120/head))
Merge: [`418c0a9525074fd1b3b0a8f422caa14a1c11e674`](https://github.com/NixOS/nixpkgs/commit/418c0a9525074fd1b3b0a8f422caa14a1c11e674)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27801001573/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/frqs27zsx7b4lfdc6fvdsrcz0kryj4hk-python3.14-jack-client-0.5.5 \
  /nix/store/hzcba8cbpch9qdjldw4i28p7kqx71glx-python3.13-jack-client-0.5.5-dist \
  /nix/store/hhf59nnxj48nkvmc39bi8lvbwljlfwj7-python3.13-jack-client-0.5.5 \
  /nix/store/f4qw8mdiwcbca82n018iwhri1mms8i9c-python3.14-jack-client-0.5.5-dist \
  /nix/store/59as5frxmhjhkn5rs3n1m2wwm5j05lmb-patchance-1.4.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/vyn50m1lsnh2a3llh3np9y7pzw4j5lll-python3.13-jack-client-0.5.5-dist \
  /nix/store/z5lhw60la1ashlj6hvqnhf7h8dlzyiqg-python3.14-jack-client-0.5.5-dist \
  /nix/store/49fwp74w3iaw7ll56afp5lq6cssa74bd-python3.13-jack-client-0.5.5 \
  /nix/store/g4g3gbh7hmnhdpmw0xsqs66nxn6bn68x-python3.14-jack-client-0.5.5
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/015kpfql7xvmqm5bma269g955dy6vpkf-python3.13-jack-client-0.5.5-dist \
  /nix/store/rfga5hjiirva0w63gq5p2vpi0q93qvd5-python3.13-jack-client-0.5.5 \
  /nix/store/6malyjy0nbp589pnrzsl1p51fmw70k4g-python3.14-jack-client-0.5.5 \
  /nix/store/ahnq1f7g8s6xzh0gvsspv3rjp96biryv-python3.14-jack-client-0.5.5-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/3ggkbzgmxy1nlxk15r5w9537qli4528f-python3.13-jack-client-0.5.5-dist \
  /nix/store/jv7hd79xjk9w080ybzjxhpw4sc9rb2mv-python3.14-jack-client-0.5.5-dist \
  /nix/store/0qba54g6h5ap2szxgdicgx1y6f7nbbd5-python3.14-jack-client-0.5.5 \
  /nix/store/9gka0slah4klzkf0a792mmpcfmxvx0rd-python3.13-jack-client-0.5.5
```
---
### `x86_64-linux`
:white_check_mark: 3 packages built:

- patchance
- python313Packages.jack-client
- python314Packages.jack-client

---
### `aarch64-linux`
:x: 1 package failed to build:

- patchance
:white_check_mark: 2 packages built:

- python313Packages.jack-client
- python314Packages.jack-client

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- python313Packages.jack-client
- python314Packages.jack-client

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- python313Packages.jack-client
- python314Packages.jack-client
