From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitify: 7.0.1 -> 7.2.0
Date: Thu, 06 Aug 2026 22:52:00 +0000
Message-ID: <549834.c5209692955@nixpkgs.nixlore.dev>
In-Reply-To: <549834@nixpkgs.nixlore.dev>
References: <549834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549834#issuecomment-5209692955
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0c5ee57`](https://github.com/Defelo/nixpkgs-review-gha/commit/0c5ee572d30921dedbc0da5f43b169ed24e4eb5b))

Command: `nixpkgs-review pr 549834`
Commit: [`12ae4e84e17b7b05ad4d656e5283197202ada441`](https://github.com/NixOS/nixpkgs/commit/12ae4e84e17b7b05ad4d656e5283197202ada441) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/12ae4e84e17b7b05ad4d656e5283197202ada441..pull/549834/head))
Merge: [`05d7766ca6d35233633083ab14d0fdbf088d183f`](https://github.com/NixOS/nixpkgs/commit/05d7766ca6d35233633083ab14d0fdbf088d183f)

Triggered by @pineapplehunter (8869894)
Logs: https://github.com/pineapplehunter/nixpkgs-review-gha/actions/runs/31129086101/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://niks3.gweb.ihavenojob.work' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/nj46jbgwr2d86ridrrcqi8gjy6r48h6w-gitify-7.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://niks3.gweb.ihavenojob.work' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/ciarr37kglslgnwqr2q2hrridrzfc13j-gitify-7.2.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://niks3.gweb.ihavenojob.work' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/0wmcjjvi3dsxai9kzymi7zbyjb3mv3m8-gitify-7.2.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- gitify

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- gitify

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- gitify
