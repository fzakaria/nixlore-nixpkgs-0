From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: 1.0.141 -> 1.0.143
Date: Sat, 20 Jun 2026 15:39:12 +0000
Message-ID: <533616.c4758795895@nixpkgs.nixlore.dev>
In-Reply-To: <533616@nixpkgs.nixlore.dev>
References: <533616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533616#issuecomment-4758795895
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 533616`
Commit: [`4f71495cda64a70e8110aa65e960b8c801eb4ce0`](https://github.com/NixOS/nixpkgs/commit/4f71495cda64a70e8110aa65e960b8c801eb4ce0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4f71495cda64a70e8110aa65e960b8c801eb4ce0..pull/533616/head))
Merge: [`03137e33d884564e1a216763a003204d6605916b`](https://github.com/NixOS/nixpkgs/commit/03137e33d884564e1a216763a003204d6605916b)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27875427566/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/d41fkgw8pbhi8v4p1w25kp8c4bw29bfq-discord-ptb-1.0.196 \
  /nix/store/yl3n2jfkcf9i6bma7n8cym4pr5cncpxb-discord-1.0.143 \
  /nix/store/hxdkxx3zxzinmbghvs5p0nx38mf4abi6-discord-development-1.0.997 \
  /nix/store/hp8hb9gkidb7vm9ylndysnjil619a3ag-discord-canary-1.0.1317
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/0kiibdrvy92iq71fqa683q7v96zvyp08-discord-canary-0.0.1165 \
  /nix/store/qspz2y7dqx6g679193zilicgrqa71s3d-discord-0.0.395 \
  /nix/store/dq771w21prj99in8f4ip73b7d3ck4f22-discord-ptb-0.0.240 \
  /nix/store/bww5gsgpc89cjidp510pn76wfbfnxckl-discord-development-1.0.999
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/i41xymjpvgqygisdl319dr440nb20nzx-discord-0.0.395 \
  /nix/store/p6m072bmrdgx9iki0gmaa8b7rzhj0v8k-discord-canary-0.0.1165 \
  /nix/store/zgkw4gqqhc54dzslpfmbblwdq692l1da-discord-development-1.0.999 \
  /nix/store/6farc8hwrlbimyald6yl2jvldd7rzirb-discord-ptb-0.0.240
```
---
### `x86_64-linux`
:white_check_mark: 4 packages built:

- discord
- discord-canary
- discord-development
- discord-ptb

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 4 packages built:

- discord
- discord-canary
- discord-development
- discord-ptb

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 4 packages built:

- discord
- discord-canary
- discord-development
- discord-ptb
