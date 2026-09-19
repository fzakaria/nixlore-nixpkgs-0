From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] difftastic: 0.70.0 -> 0.71.0
Date: Sat, 19 Sep 2026 08:43:42 +0000
Message-ID: <564759.c5740558716@nixpkgs.nixlore.dev>
In-Reply-To: <564759@nixpkgs.nixlore.dev>
References: <564759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564759#issuecomment-5740558716
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d82efe8`](https://github.com/Defelo/nixpkgs-review-gha/commit/d82efe87a01d7844431db950d1eb0f2eaa3181d3))

Command: `nixpkgs-review pr 564759`
Commit: [`3ac57424ffb8be62f10a4a5513207ab9725c8e88`](https://github.com/NixOS/nixpkgs/commit/3ac57424ffb8be62f10a4a5513207ab9725c8e88) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3ac57424ffb8be62f10a4a5513207ab9725c8e88..pull/564759/head))
Merge: [`b493f42262a1432c55f8526ea9bbf985f70f3760`](https://github.com/NixOS/nixpkgs/commit/b493f42262a1432c55f8526ea9bbf985f70f3760)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/35432426922/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/d11sgadx4q4jjbw5kw9s77f61azz7g51-nix-unit-2.35.1 \
  /nix/store/g84r9556iml19cjgln55b1asqp30hjnn-nixpkgs-lib-tests \
  /nix/store/34j63vxkv23dvanwhymcyxwyqk8vmza4-difftastic-0.71.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/r0mbz5m46p7g166pg56cdb4jfrs7070h-difftastic-0.71.0 \
  /nix/store/dbgnvaixkbmj09vix4jmbj0xprqw618g-nix-unit-2.35.1 \
  /nix/store/kf7kyql4lc9zz3607v35sdp25x42lfdl-nixpkgs-lib-tests
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/10z4j3di5jvagij245w15z8gbdpy33pp-nix-unit-2.35.1 \
  /nix/store/v4a5jah0q794p08n8604vh2prpxx8p2p-difftastic-0.71.0 \
  /nix/store/22xczs0vvmcfigj6rap4ramh57cya6pi-nixpkgs-lib-tests
```
---
### `x86_64-linux`
:white_check_mark: 3 packages built:

- difftastic
- nix-unit
- tests.lib-tests

---
### `aarch64-linux`
:white_check_mark: 3 packages built:

- difftastic
- nix-unit
- tests.lib-tests

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 3 packages built:

- difftastic
- nix-unit
- tests.lib-tests
