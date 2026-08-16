From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitify: 7.2.0 -> 7.3.3
Date: Sun, 16 Aug 2026 19:29:48 +0000
Message-ID: <552893.c5309266374@nixpkgs.nixlore.dev>
In-Reply-To: <552893@nixpkgs.nixlore.dev>
References: <552893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552893#issuecomment-5309266374
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0c5ee57`](https://github.com/Defelo/nixpkgs-review-gha/commit/0c5ee572d30921dedbc0da5f43b169ed24e4eb5b))

Command: `nixpkgs-review pr 552893`
Commit: [`ee4ec29b2f188e5cf0f7e668c22c1439337756a6`](https://github.com/NixOS/nixpkgs/commit/ee4ec29b2f188e5cf0f7e668c22c1439337756a6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ee4ec29b2f188e5cf0f7e668c22c1439337756a6..pull/552893/head))
Merge: [`ba430131309c584c79aa3b8722e06cc643190e49`](https://github.com/NixOS/nixpkgs/commit/ba430131309c584c79aa3b8722e06cc643190e49)

Triggered by @pineapplehunter (8869894)
Logs: https://github.com/pineapplehunter/nixpkgs-review-gha/actions/runs/31965299831/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://niks3.gweb.ihavenojob.work' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/0ji860dfdi8h3m90j2lb80krrq4nr1bm-gitify-7.3.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://niks3.gweb.ihavenojob.work' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/hqp8hhhbzl13khzkzpbdx63fyjjq14nv-gitify-7.3.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://niks3.gweb.ihavenojob.work' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/bvs8haxz89v8rw0hx1h0mrk9yjh659jq-gitify-7.3.3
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
