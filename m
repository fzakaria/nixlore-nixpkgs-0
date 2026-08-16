From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-productivity: 18.17.0 -> 18.19.0
Date: Sun, 16 Aug 2026 19:14:01 +0000
Message-ID: <552912.c5309199929@nixpkgs.nixlore.dev>
In-Reply-To: <552912@nixpkgs.nixlore.dev>
References: <552912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552912#issuecomment-5309199929
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0c5ee57`](https://github.com/Defelo/nixpkgs-review-gha/commit/0c5ee572d30921dedbc0da5f43b169ed24e4eb5b))

Command: `nixpkgs-review pr 552912`
Commit: [`21c7fc00973c7cbe3c890068cc40f3f8c1ca7ebc`](https://github.com/NixOS/nixpkgs/commit/21c7fc00973c7cbe3c890068cc40f3f8c1ca7ebc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/21c7fc00973c7cbe3c890068cc40f3f8c1ca7ebc..pull/552912/head))
Merge: [`3f387f4fe7bc9249130f88ef3e7510081c8aaae9`](https://github.com/NixOS/nixpkgs/commit/3f387f4fe7bc9249130f88ef3e7510081c8aaae9)

Triggered by @pineapplehunter (8869894)
Logs: https://github.com/pineapplehunter/nixpkgs-review-gha/actions/runs/31965276802/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://niks3.gweb.ihavenojob.work' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/3dy9hxwkdmjwjlvi15fnwbqr1diwysia-super-productivity-18.19.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://niks3.gweb.ihavenojob.work' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/i5ibp1sh54mkyrlgwlzkk6wzxnkl0mvj-super-productivity-18.19.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- super-productivity

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- super-productivity

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- super-productivity
