From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbirds: init at 1.6.0
Date: Sun, 11 Oct 2026 08:46:13 +0000
Message-ID: <572737.c6107265458@nixpkgs.nixlore.dev>
In-Reply-To: <572737@nixpkgs.nixlore.dev>
References: <572737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572737#issuecomment-6107265458
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c28ca54`](https://github.com/Defelo/nixpkgs-review-gha/commit/c28ca54ed1671ec15dbe3bee1313d65117b09bd1))

Command: `nixpkgs-review pr 572737`
Commit: [`af4138fe50aef3b4662edc6a0ddface0e8bd3ee6`](https://github.com/NixOS/nixpkgs/commit/af4138fe50aef3b4662edc6a0ddface0e8bd3ee6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/af4138fe50aef3b4662edc6a0ddface0e8bd3ee6..pull/572737/head))
Merge: [`167ca834dc8f1625f897a937c5ac8d5112751b65`](https://github.com/NixOS/nixpkgs/commit/167ca834dc8f1625f897a937c5ac8d5112751b65)

Triggered by @tbutter (1336537)
Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/38125471251/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/qz7m8dp1s07yjlhhrjpj2w4622iwmrw4-cbirds-1.6.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/lbhv16gkdnfzr1hx9gr6jiscgnyl6ydw-cbirds-1.6.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/31vpszxi06xxix0y5mwq0qq58yach42i-cbirds-1.6.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- cbirds

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- cbirds

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- cbirds
