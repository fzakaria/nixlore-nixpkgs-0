From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-ci-local: 4.75.1 -> 4.76.0
Date: Wed, 30 Sep 2026 16:13:37 +0000
Message-ID: <568708.c5915156011@nixpkgs.nixlore.dev>
In-Reply-To: <568708@nixpkgs.nixlore.dev>
References: <568708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568708#issuecomment-5915156011
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0c5ee57`](https://github.com/Defelo/nixpkgs-review-gha/commit/0c5ee572d30921dedbc0da5f43b169ed24e4eb5b))

Command: `nixpkgs-review pr 568708`
Commit: [`4e208c063fc8cd54b369cbcce1006005dcfd1844`](https://github.com/NixOS/nixpkgs/commit/4e208c063fc8cd54b369cbcce1006005dcfd1844) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4e208c063fc8cd54b369cbcce1006005dcfd1844..pull/568708/head))
Merge: [`cadbb79f5bbb37cb919d72d7b857b5473242e258`](https://github.com/NixOS/nixpkgs/commit/cadbb79f5bbb37cb919d72d7b857b5473242e258)

Triggered by @pineapplehunter (8869894)
Logs: https://github.com/pineapplehunter/nixpkgs-review-gha/actions/runs/36739713750/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://niks3.gweb.ihavenojob.work' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/fkf6l7vagm1jvd0qhh5j9cbafn8k4qiw-gitlab-ci-local-4.76.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://niks3.gweb.ihavenojob.work' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/rm0yvfqby6ikvpx0m2rr8q4cx3dsficr-gitlab-ci-local-4.76.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://niks3.gweb.ihavenojob.work' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/p7vmiphlb9q8advdg3zcxviqqfg5sqqi-gitlab-ci-local-4.76.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- gitlab-ci-local

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- gitlab-ci-local

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- gitlab-ci-local
