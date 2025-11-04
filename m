From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cargo-expand: modernize, adopt
Date: Tue, 04 Nov 2025 16:50:26 +0000
Message-ID: <458516.c3487002891@nixpkgs.nixlore.dev>
In-Reply-To: <458516@nixpkgs.nixlore.dev>
References: <458516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458516#issuecomment-3487002891
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 458516`
Commit: [`1cb07de49a06615a1ecb33c18a3cb6726ffa6566`](https://github.com/NixOS/nixpkgs/commit/1cb07de49a06615a1ecb33c18a3cb6726ffa6566) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1cb07de49a06615a1ecb33c18a3cb6726ffa6566..pull/458516/head))
Merge: [`5bc0268403005907a72e57a693fad78a9f320003`](https://github.com/NixOS/nixpkgs/commit/5bc0268403005907a72e57a693fad78a9f320003)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/19075250301

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-458516-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/gy1c4xwb97ac1hw4wmqs8nzxm7yyhr0y-cargo-expand-1.0.118 \
  /nix/store/5533apcldnk7dygj0f9dvd0x4rjx3kjg-fluffychat-web-2.2.0 \
  /nix/store/f7kp9nqvfzkxbsqkag5kgcnvzkri1sj4-fluffychat-web-2.2.0-pubcache \
  /nix/store/91mp3fbyrwr81g0qlkdqfvdw2khk3xri-flutter_rust_bridge_codegen-2.11.1 \
  /nix/store/bcjf4vbgx2qlzg5vn3dkbrvjl41yrjh7-irust-1.76.2 \
  /nix/store/19zy379fcpc6i7id8pl974fy17l46k7n-rustdesk-1.4.3 \
  /nix/store/vb7vr0h2fsrn89aybs3wjlr2y9slyl6q-rustdesk-1.4.3-debug \
  /nix/store/p4xzl0hjl5jvxabxqrga2c8cmbyl1a0z-rustdesk-1.4.3-pubcache
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-458516-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/26i82csnv3bqbcih5ssgx26b7y8ic7h6-cargo-expand-1.0.118 \
  /nix/store/pn9j7wjq09zcfsd6ljb1ywy58aaa2g7r-fluffychat-web-2.2.0 \
  /nix/store/3cqqsydqc2gkq0pwg9hlij7hv9v7rslc-fluffychat-web-2.2.0-pubcache \
  /nix/store/0vd97mz6hhd3qrl4l3fd1hmniw2b7i6b-flutter_rust_bridge_codegen-2.11.1 \
  /nix/store/p38mgbn407c0d1fr2nvhhghzaz158zpv-irust-1.76.2 \
  /nix/store/r9a4vrj8zmqzb15p5mqyc740piylh0si-rustdesk-1.4.3 \
  /nix/store/ab2mkrihh6mynbpi90z6sgadd614vb1c-rustdesk-1.4.3-debug \
  /nix/store/ywmbm1vj3s69iznnqgwqdapsrrj0scc6-rustdesk-1.4.3-pubcache
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-458516-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/fn26js7j4j4xz47vw7nmgngq2j29n7pn-cargo-expand-1.0.118 \
  /nix/store/xixadz3s5xp3kh0gfzy2jzhw8wq02fd5-flutter_rust_bridge_codegen-2.11.1 \
  /nix/store/1w5iv0x4l43bv7k3182s027l0xqn7s49-irust-1.76.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-458516-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/v4zz71g4piin56j84xpw93bckk7rkj14-cargo-expand-1.0.118 \
  /nix/store/q9f1jjxzp6fzs9g8qfid5yypv9hns0p3-flutter_rust_bridge_codegen-2.11.1 \
  /nix/store/xl1576mvrnkxj926v4vjx01h15iw3irq-irust-1.76.2
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- cargo-expand
- fluffychat-web
- fluffychat-web.pubcache
- flutter_rust_bridge_codegen
- irust
- rustdesk-flutter
- rustdesk-flutter.debug
- rustdesk-flutter.pubcache

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- cargo-expand
- fluffychat-web
- fluffychat-web.pubcache
- flutter_rust_bridge_codegen
- irust
- rustdesk-flutter
- rustdesk-flutter.debug
- rustdesk-flutter.pubcache

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- cargo-expand
- flutter_rust_bridge_codegen
- irust

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- cargo-expand
- flutter_rust_bridge_codegen
- irust
