From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.qiskit: 2.5.2 -> 2.6.2
Date: Sun, 14 Jun 2026 10:07:09 +0000
Message-ID: <531567.c4701416262@nixpkgs.nixlore.dev>
In-Reply-To: <531567@nixpkgs.nixlore.dev>
References: <531567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531567#issuecomment-4701416262
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531567`
Commit: [`9537f898fbdb53e93d27f5701f72e4562bb11650`](https://github.com/NixOS/nixpkgs/commit/9537f898fbdb53e93d27f5701f72e4562bb11650) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9537f898fbdb53e93d27f5701f72e4562bb11650..pull/531567/head))
Merge: [`e76acd03f18f0dcd9c443ced5aef34033d9b6486`](https://github.com/NixOS/nixpkgs/commit/e76acd03f18f0dcd9c443ced5aef34033d9b6486)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27494891342/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/34z5i8c600yd1n0rnr89i9dpmnal3ajx-python3.13-qiskit-2.4.2 \
  /nix/store/plds8vs4bvpzbxxp1lpi1a5nsrw4nmcd-python3.14-qiskit-2.4.2-dist \
  /nix/store/0gykvlfphc4n7z7g8nq66b4dd69rznfz-python3.14-qiskit-2.4.2 \
  /nix/store/l7rn367i4312s9bpv9x64q816c0a1xs1-python3.13-qiskit-2.4.2-dist \
  /nix/store/hw81ydjgh4qv8lqigk210bw623bik13s-python3.13-qiskit-aer-0.17.2-dist \
  /nix/store/gr9bg478ismsyxmgk8lrf95c88a9bi0w-python3.14-qiskit-aer-0.17.2 \
  /nix/store/8laxf3ay1mgslqg82280izdfamapq993-python3.13-qiskit-aer-0.17.2 \
  /nix/store/jf4p5lhyhq3dxhcn4rmx0zkp76ifahfc-python3.14-qiskit-aer-0.17.2-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/k6sjad70r7ab4k1fg335kyrrp9k44zl1-python3.13-qiskit-aer-0.17.2 \
  /nix/store/f1mhl92v93myd1raydablw2ps9mylq7c-python3.13-qiskit-2.4.2 \
  /nix/store/lbvyhc5f8r9fq6kdls1w0dj4ihz4am4b-python3.14-qiskit-aer-0.17.2-dist \
  /nix/store/zbqz7fznrllny7fxnadsr4z1nawsscdl-python3.14-qiskit-2.4.2-dist \
  /nix/store/p45q6w0kx8r8xxry4y4v75sm2xp35nqr-python3.14-qiskit-2.4.2 \
  /nix/store/aahba8ax1s39k35crlp6w840l2f55bzv-python3.13-qiskit-aer-0.17.2-dist \
  /nix/store/6gkgpazmcxdlkzdgkv94n44h0p8icc2s-python3.13-qiskit-2.4.2-dist \
  /nix/store/s4ff2b9kcipqw2kxx7mspcnv1pp7ip6n-python3.14-qiskit-aer-0.17.2
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/raaw5kzxamv95ycwvbshgmnlwj1ys9v7-python3.13-qiskit-2.4.2 \
  /nix/store/0jcmz0rqm7axw8zdnm1waby2ak1f7pqv-python3.13-qiskit-2.4.2-dist \
  /nix/store/fqp6ffzdml74lxssxj8xpv0q0cz2ikj0-python3.14-qiskit-2.4.2 \
  /nix/store/ys51ir6a0frdzjbncasnj12mjmbsbgdm-python3.14-qiskit-2.4.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/4cymq30ap4h5hsyfgffycqb2bh1hk5q5-python3.13-qiskit-2.4.2 \
  /nix/store/i8dc7cpj50hiadjpkglsxvxm1mnp1y0j-python3.14-qiskit-2.4.2-dist \
  /nix/store/gcny1xnw7n606vydyr2bsxwsas7jl6l2-python3.14-qiskit-2.4.2 \
  /nix/store/14jpjxf7gkwlrj9dr1bhchi3pb08ln34-python3.13-qiskit-2.4.2-dist
```
---
### `x86_64-linux`
:white_check_mark: 4 packages built:

- python313Packages.qiskit
- python313Packages.qiskit-aer
- python314Packages.qiskit
- python314Packages.qiskit-aer

---
### `aarch64-linux`
:white_check_mark: 4 packages built:

- python313Packages.qiskit
- python313Packages.qiskit-aer
- python314Packages.qiskit
- python314Packages.qiskit-aer

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- python313Packages.qiskit
- python314Packages.qiskit

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- python313Packages.qiskit
- python314Packages.qiskit
