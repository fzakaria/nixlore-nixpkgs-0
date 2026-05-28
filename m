From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] espresso: fix build
Date: Thu, 28 May 2026 04:20:26 +0000
Message-ID: <524997.c4560802601@nixpkgs.nixlore.dev>
In-Reply-To: <524997@nixpkgs.nixlore.dev>
References: <524997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524997#issuecomment-4560802601
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 524997`
Commit: [`86126347f9440a580255d975d65c687f9b7f7010`](https://github.com/NixOS/nixpkgs/commit/86126347f9440a580255d975d65c687f9b7f7010) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/86126347f9440a580255d975d65c687f9b7f7010..pull/524997/head))
Merge: [`80e0543ee9e432d9ae2e32b2541509841b45bf35`](https://github.com/NixOS/nixpkgs/commit/80e0543ee9e432d9ae2e32b2541509841b45bf35)

Logs: https://github.com/pineapplehunter/nixpkgs-review-gha/actions/runs/26554300554

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-524997-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://niks3-storage.gweb.ihavenojob.work' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/5w9qzn3941y91y5paif54m5iq0b93fyp-espresso-2.4 \
  /nix/store/divn4hpfixai5gr9pa5zcly6l82zdl8n-espresso-2.4-man
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-524997-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://niks3-storage.gweb.ihavenojob.work' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/1b6s15djhwx2pknczsfnw4mhg0qf62g5-espresso-2.4 \
  /nix/store/kwljvqdqsqhb1d61kpvnpcxf9rqp5iyy-espresso-2.4-man
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-524997-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://niks3-storage.gweb.ihavenojob.work' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/cri56fyzyvi3ij5pqrg74yj43zj1n1k8-espresso-2.4 \
  /nix/store/nkglpz495q0c9vi6l781hbw894pbqg6h-espresso-2.4-man
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-524997-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://niks3-storage.gweb.ihavenojob.work' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/c3f9dwsi5lsvbyx82fvc7fm55qzqsmkq-espresso-2.4 \
  /nix/store/24nwjzsask0yl0j7gv0d1zlki5f6xvpy-espresso-2.4-man
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- espresso
- espresso.man

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- espresso
- espresso.man

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- espresso
- espresso.man

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- espresso
- espresso.man
