From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svix-server: 1.96.1 -> 2.9.0
Date: Fri, 23 Oct 2026 19:02:44 +0000
Message-ID: <542930.c6372573754@nixpkgs.nixlore.dev>
In-Reply-To: <542930@nixpkgs.nixlore.dev>
References: <542930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542930#issuecomment-6372573754
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 542930`
Commit: [`ae6073c71a4854e469de75c044441f1a1aa6f12a`](https://github.com/NixOS/nixpkgs/commit/ae6073c71a4854e469de75c044441f1a1aa6f12a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ae6073c71a4854e469de75c044441f1a1aa6f12a..pull/542930/head))
Merge: [`df45fc3e1df6913ed0cca2aecbc76b076d738a67`](https://github.com/NixOS/nixpkgs/commit/df45fc3e1df6913ed0cca2aecbc76b076d738a67)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40005341288/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z3252bd9p8s9fslwfdxz8klh2376gjxs-svix-server-2.8.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w3h21kjqybw19jx70hzngqsrnlcs7bja-svix-server-2.8.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y3skqa9j983id3ydw4kp2c3v6f965492-svix-server-2.8.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- svix-server

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- svix-server

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- svix-server
