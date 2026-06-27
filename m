From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgrok: update to pnpm 11
Date: Sat, 27 Jun 2026 08:25:55 +0000
Message-ID: <535933.c4816069852@nixpkgs.nixlore.dev>
In-Reply-To: <535933@nixpkgs.nixlore.dev>
References: <535933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535933#issuecomment-4816069852
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`620301f`](https://github.com/Defelo/nixpkgs-review-gha/commit/620301f0c7cab80fc75b3bd4ac8e05d5c8e1d561))

Command: `nixpkgs-review pr 535933`
Commit: [`9db30afab530488312db89e648687299103dcdb8`](https://github.com/NixOS/nixpkgs/commit/9db30afab530488312db89e648687299103dcdb8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9db30afab530488312db89e648687299103dcdb8..pull/535933/head))
Merge: [`0bccb5b6bd04e553025fe330a9c5df0d6be11fe4`](https://github.com/NixOS/nixpkgs/commit/0bccb5b6bd04e553025fe330a9c5df0d6be11fe4)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28283356586/attempts/3

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/1jqk99mfhpwfk5p3j70n4grkkfys77hi-pgrok-1.7.0-server \
  /nix/store/ydmv4w0nqj5la2nv1q7nl1k8pznilhzp-pgrok-1.7.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/7bzl29q5hzz6c5crg27wc50gymg6xjq5-pgrok-1.7.0-server \
  /nix/store/drcfwjkhvgjid4m0k5hb7gjqc35w729m-pgrok-1.7.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- pgrok

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- pgrok

---
### `x86_64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- pgrok

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- pgrok
