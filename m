From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mystmd: Prune non-prod deps before install
Date: Thu, 22 Oct 2026 17:38:01 +0000
Message-ID: <576660.c6347200085@nixpkgs.nixlore.dev>
In-Reply-To: <576660@nixpkgs.nixlore.dev>
References: <576660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576660#issuecomment-6347200085
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c28ca54`](https://github.com/Defelo/nixpkgs-review-gha/commit/c28ca54ed1671ec15dbe3bee1313d65117b09bd1))

Command: `nixpkgs-review pr 576660`
Commit: [`84b91dd709be930d69d12718363b99fdfef2f86d`](https://github.com/NixOS/nixpkgs/commit/84b91dd709be930d69d12718363b99fdfef2f86d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/84b91dd709be930d69d12718363b99fdfef2f86d..pull/576660/head))
Merge: [`5f8e197f33e111ff6c7b394035f93e02c7c2e4e1`](https://github.com/NixOS/nixpkgs/commit/5f8e197f33e111ff6c7b394035f93e02c7c2e4e1)

Triggered by @tbutter (1336537)
Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/39823227876/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/j6fssgy32xs4qycn33bid52v90y125r5-mystmd-1.9.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/1f0spi140v9z3ywixfw3bk6lnal3fz9w-mystmd-1.9.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/r4ydbgpriqvi93crqfhi1y48z2k9pr8n-mystmd-1.9.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- mystmd

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- mystmd

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- mystmd
