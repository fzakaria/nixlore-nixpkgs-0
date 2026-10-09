From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] goredo: 2.6.0 -> 2.10.0, modernize, update homepage and source URL
Date: Fri, 09 Oct 2026 14:59:49 +0000
Message-ID: <527897.c6083479820@nixpkgs.nixlore.dev>
In-Reply-To: <527897@nixpkgs.nixlore.dev>
References: <527897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527897#issuecomment-6083479820
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`05be241`](https://github.com/Defelo/nixpkgs-review-gha/commit/05be2410ba6775b612fe733127703ec71b3b3425))

Command: `nixpkgs-review pr 527897`
Commit: [`d03c04e0fbde6eaf7e9e5efe847f69722e2c0aa6`](https://github.com/NixOS/nixpkgs/commit/d03c04e0fbde6eaf7e9e5efe847f69722e2c0aa6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d03c04e0fbde6eaf7e9e5efe847f69722e2c0aa6..pull/527897/head))
Merge: [`29ea1e1df1469964b5cd7d0c6ee85ffba5926646`](https://github.com/NixOS/nixpkgs/commit/29ea1e1df1469964b5cd7d0c6ee85ffba5926646)

Triggered by @acid-bong (94849097)
Logs: https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/36297001473/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/6d6d1wkbmmc18rlw3vqpyrnfivk9c3ka-goredo-2.10.0 \
  /nix/store/71fjrs6pz09b8hpdj8drxxhwbg02kii7-goredo-2.10.0-info
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/mpz1k6k2w787i194ffssavvqxgahpvgz-goredo-2.10.0 \
  /nix/store/87yfbbzrqpns7qpca80qi8wy16xql45w-goredo-2.10.0-info
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/8n7sil838c6j9qlzp86p01a5aq8ia9c4-goredo-2.10.0 \
  /nix/store/bhzy00jqd2w7vq6z49hg8h2i9idr2n51-goredo-2.10.0-info
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- goredo

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- goredo

---
### `aarch64-darwin` (sandbox = true)
:white_check_mark: 1 package built:

- goredo
