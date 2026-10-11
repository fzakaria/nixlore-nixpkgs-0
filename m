From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-ci-local: 4.76.0 -> 4.76.1
Date: Sun, 11 Oct 2026 23:57:18 +0000
Message-ID: <572970.c6115338391@nixpkgs.nixlore.dev>
In-Reply-To: <572970@nixpkgs.nixlore.dev>
References: <572970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572970#issuecomment-6115338391
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0c5ee57`](https://github.com/Defelo/nixpkgs-review-gha/commit/0c5ee572d30921dedbc0da5f43b169ed24e4eb5b))

Command: `nixpkgs-review pr 572970`
Commit: [`7fd50d344c1a0465cbebd31e5f9bb00bdfb30277`](https://github.com/NixOS/nixpkgs/commit/7fd50d344c1a0465cbebd31e5f9bb00bdfb30277) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7fd50d344c1a0465cbebd31e5f9bb00bdfb30277..pull/572970/head))
Merge: [`9ed7328db690cc7c32197d973de25306d5ca5057`](https://github.com/NixOS/nixpkgs/commit/9ed7328db690cc7c32197d973de25306d5ca5057)

Triggered by @pineapplehunter (8869894)
Logs: https://github.com/pineapplehunter/nixpkgs-review-gha/actions/runs/38185628931/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://niks3.gweb.ihavenojob.work' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/wxglpp5z70zfwl0rccz37hwl3ajyizw6-gitlab-ci-local-4.76.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://niks3.gweb.ihavenojob.work' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/qdscmrhh74najf8nrvxl31crxn1s5vxd-gitlab-ci-local-4.76.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://niks3.gweb.ihavenojob.work' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/g0mrmxyx6wg5npny79xq7xh6jbympxyr-gitlab-ci-local-4.76.1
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
