From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitify: 7.7.0 -> 7.8.0
Date: Mon, 14 Sep 2026 08:11:40 +0000
Message-ID: <563099.c5660980152@nixpkgs.nixlore.dev>
In-Reply-To: <563099@nixpkgs.nixlore.dev>
References: <563099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563099#issuecomment-5660980152
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0c5ee57`](https://github.com/Defelo/nixpkgs-review-gha/commit/0c5ee572d30921dedbc0da5f43b169ed24e4eb5b))

Command: `nixpkgs-review pr 563099`
Commit: [`a3c09b22ad2bb30d8eb8f33467e10c6b81145199`](https://github.com/NixOS/nixpkgs/commit/a3c09b22ad2bb30d8eb8f33467e10c6b81145199) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a3c09b22ad2bb30d8eb8f33467e10c6b81145199..pull/563099/head))
Merge: [`679205f000754ce633fc9fcdffbb453c7dae5235`](https://github.com/NixOS/nixpkgs/commit/679205f000754ce633fc9fcdffbb453c7dae5235)

Triggered by @pineapplehunter (8869894)
Logs: https://github.com/pineapplehunter/nixpkgs-review-gha/actions/runs/34819448980/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://niks3.gweb.ihavenojob.work' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/6k2jl5a68bvgdj5h441qf6850k5s1l0a-gitify-7.8.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://niks3.gweb.ihavenojob.work' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/wrznpar2gi1jmhgr7c1m5pvzdk25shrj-gitify-7.8.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://niks3.gweb.ihavenojob.work' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/6dws2cwiw02vpf552sq1pysbrmqmkvxf-gitify-7.8.0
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
