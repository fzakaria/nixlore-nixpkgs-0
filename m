From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dealii: init at 9.7.1
Date: Sat, 14 Feb 2026 18:35:20 +0000
Message-ID: <490423.c3902331589@nixpkgs.nixlore.dev>
In-Reply-To: <490423@nixpkgs.nixlore.dev>
References: <490423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490423#issuecomment-3902331589
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 490423`
Commit: [`5f5c60cbe440eefc252ad8dedd7d5445775cdc8f`](https://github.com/NixOS/nixpkgs/commit/5f5c60cbe440eefc252ad8dedd7d5445775cdc8f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5f5c60cbe440eefc252ad8dedd7d5445775cdc8f..pull/490423/head))
Merge: [`0e937ebb4a07bee5a0bfff0c366743b083b0baff`](https://github.com/NixOS/nixpkgs/commit/0e937ebb4a07bee5a0bfff0c366743b083b0baff)

Logs: https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/22021551993

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-490423-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/pq8kvx2csvkc96kcxa8qf19rhq52gqmi-dealii-9.7.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-490423-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/x658ijccv7ka8i94aw89rglg3vq1dcdm-dealii-9.7.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-490423-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/vr5w14mqfk800xmlaipvafqz1csbj2vw-dealii-9.7.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-490423-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/v2dssjnvvvkb88xnaqxnfhpf7s00d54z-dealii-9.7.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dealii

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dealii

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- dealii

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- dealii
