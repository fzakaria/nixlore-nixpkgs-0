From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circt: 1.147.0 -> 1.149.0
Date: Wed, 10 Jun 2026 05:15:27 +0000
Message-ID: <530181.c4666801621@nixpkgs.nixlore.dev>
In-Reply-To: <530181@nixpkgs.nixlore.dev>
References: <530181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530181#issuecomment-4666801621
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b1028cc`](https://github.com/Defelo/nixpkgs-review-gha/commit/b1028cc2819c714b6d2cb2809f3568bd00813d00))

Command: `nixpkgs-review pr 530181`
Commit: [`c02366d712ffbaaa311455e99cdee7e85ccf1519`](https://github.com/NixOS/nixpkgs/commit/c02366d712ffbaaa311455e99cdee7e85ccf1519) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c02366d712ffbaaa311455e99cdee7e85ccf1519..pull/530181/head))
Merge: [`633c58cef93e65c288a7dcf4ecd91dcee9271ab6`](https://github.com/NixOS/nixpkgs/commit/633c58cef93e65c288a7dcf4ecd91dcee9271ab6)

Logs: https://github.com/pineapplehunter/nixpkgs-review-gha/actions/runs/27249712299

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://niks3-storage.gweb.ihavenojob.work' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/1ifpgw2qpyyddswqf1z8mrvw8af1h0pa-circt-1.149.0 \
  /nix/store/xsdgb8ai2766p1cq59ydk7nsfyc7ziaj-circt-1.149.0-dev \
  /nix/store/74xvyvcls2vgbc1lxj3hphrfv0yn3m70-circt-1.149.0-lib
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://niks3-storage.gweb.ihavenojob.work' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/dn835im5fyinx9hblcrmyda8zxzxz8na-circt-1.149.0-lib \
  /nix/store/gb1als6284nm26090sdgqgr4zhf945pn-circt-1.149.0 \
  /nix/store/a97yn3qddyh67jicjbkba6ibiz4q46p7-circt-1.149.0-dev
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://niks3-storage.gweb.ihavenojob.work' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/05vzbrnmfj2pg5xx6v4blr25x9a0mnpk-circt-1.149.0-lib \
  /nix/store/ncg7qbp5l0xs3faidh0y29lgyq1ymqcn-circt-1.149.0 \
  /nix/store/phn3rvfb19677c2z01gw1z798apmhmsv-circt-1.149.0-dev
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- circt

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- circt

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- circt

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- circt
