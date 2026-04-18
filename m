From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pdf-oxide: init at 0.3.32
Date: Sat, 18 Apr 2026 18:39:25 +0000
Message-ID: <510999.c4274337514@nixpkgs.nixlore.dev>
In-Reply-To: <510999@nixpkgs.nixlore.dev>
References: <510999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510999#issuecomment-4274337514
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 510999`
Commit: [`bc449b3ce687515a23732e28e69cf5266e7c5344`](https://github.com/NixOS/nixpkgs/commit/bc449b3ce687515a23732e28e69cf5266e7c5344) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bc449b3ce687515a23732e28e69cf5266e7c5344..pull/510999/head))
Merge: [`121c66b98ccaee13d97415c00e164dd4af6c8cc6`](https://github.com/NixOS/nixpkgs/commit/121c66b98ccaee13d97415c00e164dd4af6c8cc6)

Logs: https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/24610901824

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-510999-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/qrsl4nr77nddlwwjfyak3m9w7lfm4kqq-python3.13-pdf-oxide-0.3.32 \
  /nix/store/yhdy3migj93jm0c8rrlzydbxllrrjxs1-python3.13-pdf-oxide-0.3.32-dist \
  /nix/store/wplgk0536cr7baqj3zxdikyynm18vs0r-python3.14-pdf-oxide-0.3.32 \
  /nix/store/v6i14smdkczfaycsv6qnzb0fkacwni7z-python3.14-pdf-oxide-0.3.32-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-510999-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/mlfyrpcal3s0i9s66dy598y9m70nm7nm-python3.13-pdf-oxide-0.3.32 \
  /nix/store/y6idmabf7hm4h8p7xl2c9paj75hwpdbr-python3.13-pdf-oxide-0.3.32-dist \
  /nix/store/zqlydcl08ld4ss6y3h6d1m1rjkgx4wyf-python3.14-pdf-oxide-0.3.32 \
  /nix/store/f3y3359kpb5aq56g64fih5ddww97kiql-python3.14-pdf-oxide-0.3.32-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-510999-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/gvl7w1lgm94g5x2p8yds3gzh1z8zxmjf-python3.13-pdf-oxide-0.3.32 \
  /nix/store/xb83fv6hhi8msvhfyb9asrff14dxsprb-python3.13-pdf-oxide-0.3.32-dist \
  /nix/store/5k6wk2v8wiksfs9dpminlb26zvilgnhs-python3.14-pdf-oxide-0.3.32 \
  /nix/store/zsailm9b5ngmqz94rfp3jai8yc2b9l7d-python3.14-pdf-oxide-0.3.32-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-510999-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/6557df193gabw8igwsddfx4vn1dm44z8-python3.13-pdf-oxide-0.3.32 \
  /nix/store/2aw0pmkpkbjsy8aax9wvkva5gqg5a0sw-python3.13-pdf-oxide-0.3.32-dist \
  /nix/store/h2rrm2kxk7dq37vfg1wckd3q8s8nzkj2-python3.14-pdf-oxide-0.3.32 \
  /nix/store/ai8iyag6n1kclm2fcms2816p99bcpdqj-python3.14-pdf-oxide-0.3.32-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.pdf-oxide
- python313Packages.pdf-oxide.dist
- python314Packages.pdf-oxide
- python314Packages.pdf-oxide.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.pdf-oxide
- python313Packages.pdf-oxide.dist
- python314Packages.pdf-oxide
- python314Packages.pdf-oxide.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python313Packages.pdf-oxide
- python313Packages.pdf-oxide.dist
- python314Packages.pdf-oxide
- python314Packages.pdf-oxide.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python313Packages.pdf-oxide
- python313Packages.pdf-oxide.dist
- python314Packages.pdf-oxide
- python314Packages.pdf-oxide.dist
