From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circt: 1.163.0 -> 1.164.0
Date: Fri, 27 Nov 2026 23:15:36 +0000
Message-ID: <594078.c7230000303@nixpkgs.nixlore.dev>
In-Reply-To: <594078@nixpkgs.nixlore.dev>
References: <594078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594078#issuecomment-7230000303
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5c77b0b`](https://github.com/Defelo/nixpkgs-review-gha/commit/5c77b0b957e191af9ba8165dd383ab4b6d79a265))

Command: `nixpkgs-review pr 594078`
Commit: [`7f73c4779788f4c63980b0a73206d8142d48833d`](https://github.com/NixOS/nixpkgs/commit/7f73c4779788f4c63980b0a73206d8142d48833d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7f73c4779788f4c63980b0a73206d8142d48833d..pull/594078/head))
Merge: [`c3cc524ee237e15a51dab27dcaac4d3ac2540910`](https://github.com/NixOS/nixpkgs/commit/c3cc524ee237e15a51dab27dcaac4d3ac2540910)

Triggered by @pineapplehunter (8869894)
Logs: https://github.com/pineapplehunter/nixpkgs-review-gha/actions/runs/46077380620/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://niks3.gweb.ihavenojob.work' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/y567rx3qry945859xqcvqifw2l12dmyf-circt-1.164.0-lib \
  /nix/store/bp827cm7pg8h5m36mc9y4vxz6gy4jxjv-circt-1.164.0-dev \
  /nix/store/sc5jfvd7bwr2v4sg0whglkhdj1ll112g-circt-1.164.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://niks3.gweb.ihavenojob.work' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/rrlxq7diqkdxn85cmnz87bv22aq4fr57-circt-1.164.0 \
  /nix/store/dgsxsrmjm4p6bavzanwm4qssmqcivdhg-circt-1.164.0-dev \
  /nix/store/wdisq2jlnbz2mkcj978mvbgl971f1drm-circt-1.164.0-lib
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
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- circt
