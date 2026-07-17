From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mergiraf: 0.17.0 -> 0.18.0
Date: Fri, 17 Jul 2026 09:19:21 +0000
Message-ID: <542696.c5001322943@nixpkgs.nixlore.dev>
In-Reply-To: <542696@nixpkgs.nixlore.dev>
References: <542696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542696#issuecomment-5001322943
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`434cc06`](https://github.com/Defelo/nixpkgs-review-gha/commit/434cc06e968970fc5328cf1fe80bc2803cb6f8a2))

Command: `nixpkgs-review pr 542696`
Commit: [`830113efa8f4fe14a5363422474fb926f9db84ca`](https://github.com/NixOS/nixpkgs/commit/830113efa8f4fe14a5363422474fb926f9db84ca) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/830113efa8f4fe14a5363422474fb926f9db84ca..pull/542696/head))
Merge: [`b6e9a445b8d7e15469e24af1e62df17292bc462a`](https://github.com/NixOS/nixpkgs/commit/b6e9a445b8d7e15469e24af1e62df17292bc462a)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/29569012006/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/k6bllrv3w55whmrppi7mhdy7mnavkvxd-mergiraf-0.18.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vqnbd40mqkzxxcshp9gq4pd4lnlwwaij-mergiraf-0.18.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/65schg9gpcifyl5h09vnipqy9ac7i2j3-mergiraf-0.18.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- mergiraf

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- mergiraf

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- mergiraf
