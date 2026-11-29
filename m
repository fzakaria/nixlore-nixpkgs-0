From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] traefik: 3.7.16 -> 3.8.0
Date: Sun, 29 Nov 2026 18:10:03 +0000
Message-ID: <595142.c7260265537@nixpkgs.nixlore.dev>
In-Reply-To: <595142@nixpkgs.nixlore.dev>
References: <595142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595142#issuecomment-7260265537
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 595142 --tests`
Commit: [`6c8c92b4f7d6fb6cf4991a54c36107bc5182df7c`](https://github.com/NixOS/nixpkgs/commit/6c8c92b4f7d6fb6cf4991a54c36107bc5182df7c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6c8c92b4f7d6fb6cf4991a54c36107bc5182df7c..pull/595142/head))
Merge: [`c22d300040ec5e2fefb520891c813c45217d1130`](https://github.com/NixOS/nixpkgs/commit/c22d300040ec5e2fefb520891c813c45217d1130)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/46290257690/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/l639y15fivi6fyfa8p3sa1jb8f439n1q-vm-test-run-traefik \
  /nix/store/dzyiwm3xhy9ddhxz36z01xg8nc4nz6qd-traefik-3.8.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/0k9fci912wp44khw12kw936sq1vfqg00-traefik-3.8.0
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/3xl3flpcg3ls29waf0jklbmg01qag3m5-traefik-3.8.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/3nk4b8274nhd27qdnh5mdyl4y9zz0grc-traefik-3.8.0
```
---
### `x86_64-linux`
:white_check_mark: 1 test built:

- traefik.tests.traefik
:white_check_mark: 1 package built:

- traefik

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- traefik
:grey_question: 1 package not supported on this runner:

- traefik.tests.traefik

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- traefik

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- traefik
