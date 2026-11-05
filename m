From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anyzls: init
Date: Thu, 05 Nov 2026 15:34:58 +0000
Message-ID: <578341.c6662094072@nixpkgs.nixlore.dev>
In-Reply-To: <578341@nixpkgs.nixlore.dev>
References: <578341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578341#issuecomment-6662094072
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`2ec0d14`](https://github.com/Defelo/nixpkgs-review-gha/commit/2ec0d14d35f29363fd79771112d22f0b6da774c6))

Command: `nixpkgs-review pr 578341 --tests`
Commit: [`00ebb264ef9c67beddeaa3744af3f8785b483f14`](https://github.com/NixOS/nixpkgs/commit/00ebb264ef9c67beddeaa3744af3f8785b483f14) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/00ebb264ef9c67beddeaa3744af3f8785b483f14..pull/578341/head))
Merge: [`bd16599b94c1230b9e19b44ad2867b90416f129c`](https://github.com/NixOS/nixpkgs/commit/bd16599b94c1230b9e19b44ad2867b90416f129c)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/42049634791/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/frd4gb7psawa06699mxb36bkfjr18i8m-anyzig-2026_11_03 \
  /nix/store/1f5hj6kwrmkqfl7cyc5g5z1ayyh9vfci-anyzls-2026_11_03
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/av953kq7f36jrpsx5biqq8an4wqdxjjs-anyzig-2026_11_03 \
  /nix/store/0xwxzqf5rap4ljvczm4zng14hc0g2d7l-anyzls-2026_11_03
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/p0h6yx2pv9bfvg9bx8w2mq5bx9s47lqq-anyzls-2026_11_03 \
  /nix/store/10c6mnj55p8zsnkb87h2jdbaijag2wai-anyzig-2026_11_03
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- anyzig
- anyzls

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- anyzig
- anyzls

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- anyzig
- anyzls
