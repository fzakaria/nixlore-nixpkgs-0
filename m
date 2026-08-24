From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitify: 7.3.3 -> 7.5.0
Date: Mon, 24 Aug 2026 14:11:21 +0000
Message-ID: <556023.c5396426110@nixpkgs.nixlore.dev>
In-Reply-To: <556023@nixpkgs.nixlore.dev>
References: <556023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556023#issuecomment-5396426110
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0c5ee57`](https://github.com/Defelo/nixpkgs-review-gha/commit/0c5ee572d30921dedbc0da5f43b169ed24e4eb5b))

Command: `nixpkgs-review pr 556023`
Commit: [`f37116ad4d360e61ef768127627f2609f873fad8`](https://github.com/NixOS/nixpkgs/commit/f37116ad4d360e61ef768127627f2609f873fad8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f37116ad4d360e61ef768127627f2609f873fad8..pull/556023/head))
Merge: [`579fd6690f2cd0197540eaad6bba54367ac0d562`](https://github.com/NixOS/nixpkgs/commit/579fd6690f2cd0197540eaad6bba54367ac0d562)

Triggered by @pineapplehunter (8869894)
Logs: https://github.com/pineapplehunter/nixpkgs-review-gha/actions/runs/32735119603/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://niks3.gweb.ihavenojob.work' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/j00dc15nvxjw9fgqqfdwzbssf7zlsy8h-gitify-7.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://niks3.gweb.ihavenojob.work' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/jv5f4ncpj91l9sdm7kd50dwlz1s7fkg9-gitify-7.5.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://niks3.gweb.ihavenojob.work' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/wk3v9iqxlvdsb7w989cnmq27lqa53pdr-gitify-7.5.0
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
