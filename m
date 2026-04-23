From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ammonite: 3.0.6 -> 3.0.9
Date: Thu, 23 Apr 2026 04:59:21 +0000
Message-ID: <512637.c4301828995@nixpkgs.nixlore.dev>
In-Reply-To: <512637@nixpkgs.nixlore.dev>
References: <512637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512637#issuecomment-4301828995
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 512637`
Commit: [`2c5d48c453bde6e594f615f71a796f7bb809227d`](https://github.com/NixOS/nixpkgs/commit/2c5d48c453bde6e594f615f71a796f7bb809227d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2c5d48c453bde6e594f615f71a796f7bb809227d..pull/512637/head))
Merge: [`6b2a2cb8ada2650a8464a6249eb815760af13518`](https://github.com/NixOS/nixpkgs/commit/6b2a2cb8ada2650a8464a6249eb815760af13518)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/24817453131

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-512637-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/6f9ji8hnrifhqg1qphy4lkr9n13yr9p1-ammonite-3.0.9 \
  /nix/store/910475wc9gplq7hs8rk4vyadpm2v7lan-ammonite-3.0.9 \
  /nix/store/ig8gja9a8afady48063i9gdsn24l819s-ammonite-3.0.9
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-512637-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/03grmqj10j8d69kkg246c9pvh9gcrzlz-ammonite-3.0.9 \
  /nix/store/6530awx584cpm86fbg8wkca9r5vmlfac-ammonite-3.0.9 \
  /nix/store/0w8ny816a6163hydcyj2jwa8qljdcqgc-ammonite-3.0.9
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-512637-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/cryfgkf8lb2brz2k0ndsng4ws7jfj8m3-ammonite-3.0.9 \
  /nix/store/63kmvbv35vbl17vvx8b0cdbs4as96bna-ammonite-3.0.9 \
  /nix/store/2689g7dxk0hxgdjzwnrzwda3ygsgn42q-ammonite-3.0.9
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-512637-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/1r9k9b7y15av921s4sz5j80npvjp1dcq-ammonite-3.0.9 \
  /nix/store/r6lq9mjb6z6z0r9azhqffzh8kv12rdx4-ammonite-3.0.9 \
  /nix/store/37p8k6w9lq5i33cvfj9kqxc81pqvmw55-ammonite-3.0.9
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- ammonite (ammonite_3_3)
- ammonite_2_12
- ammonite_2_13

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- ammonite (ammonite_3_3)
- ammonite_2_12
- ammonite_2_13

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- ammonite (ammonite_3_3)
- ammonite_2_12
- ammonite_2_13

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- ammonite (ammonite_3_3)
- ammonite_2_12
- ammonite_2_13
