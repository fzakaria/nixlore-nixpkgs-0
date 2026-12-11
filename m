From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tantivy-go: regenerate lockfile
Date: Fri, 11 Dec 2026 11:10:41 +0000
Message-ID: <600727.c7618537466@nixpkgs.nixlore.dev>
In-Reply-To: <600727@nixpkgs.nixlore.dev>
References: <600727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600727#issuecomment-7618537466
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 600727`
Commit: [`6f9066829825f22c78c679cf58b9e3ca669a881f`](https://github.com/NixOS/nixpkgs/commit/6f9066829825f22c78c679cf58b9e3ca669a881f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6f9066829825f22c78c679cf58b9e3ca669a881f..pull/600727/head))
Merge: [`7c0bd81e9704019989657241d8a7773cb9c6712a`](https://github.com/NixOS/nixpkgs/commit/7c0bd81e9704019989657241d8a7773cb9c6712a)

Triggered by @Adda0 (52529234)
Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/48767473886/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/f3rwgihlfdhrwnv7wvr9d0vs2f9219rn-tantivy-go-1.0.6 \
  /nix/store/cf09npjg259yf7vr79crckyi8y462b53-anytype-0.57.7 \
  /nix/store/sqmk7x669pxx9mhbbw37msi4623sb9n9-anytype-heart-0.51.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/cxqxvv8fa55hqmjlr7rih73gss4zmpdb-anytype-heart-0.51.7 \
  /nix/store/zb5gx2hilw4pp01ivp8vgfzzwfqp54bj-tantivy-go-1.0.6 \
  /nix/store/zv3q95y92nbqpply6ahvvibxx1waplk5-anytype-0.57.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/m7205n1jx8v5s9kaqn8l8lin3lingkk7-tantivy-go-1.0.6 \
  /nix/store/62ffyrmjhxj2qdfw05i118cvgih29ckl-anytype-cli-0.4.0
```
---
### `x86_64-linux`
:x: 1 package failed to build:

- anytype-cli
:white_check_mark: 3 packages built:

- tantivy-go
- anytype-heart
- anytype

---
### `aarch64-linux`
:x: 1 package failed to build:

- anytype-cli
:white_check_mark: 3 packages built:

- tantivy-go
- anytype-heart
- anytype

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- anytype-cli
- tantivy-go
