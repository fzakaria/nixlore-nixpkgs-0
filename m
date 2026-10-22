From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archivemount: 1b -> 1c
Date: Thu, 22 Oct 2026 10:32:25 +0000
Message-ID: <568066.c6338618631@nixpkgs.nixlore.dev>
In-Reply-To: <568066@nixpkgs.nixlore.dev>
References: <568066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568066#issuecomment-6338618631
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 568066`
Commit: [`28c31b11a7a8b0b0d8afe2321d921190ae5d476c`](https://github.com/NixOS/nixpkgs/commit/28c31b11a7a8b0b0d8afe2321d921190ae5d476c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/28c31b11a7a8b0b0d8afe2321d921190ae5d476c..pull/568066/head))
Merge: [`5900c40699f34269c55943f39c44ed5387ce12bd`](https://github.com/NixOS/nixpkgs/commit/5900c40699f34269c55943f39c44ed5387ce12bd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39682152801/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q882askgqazzx8wpiwi3q2ryypf3kcbf-archivemount-1c
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d1gqinalrzibmwzd5pdv8csgc0lwjx0a-archivemount-1c
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- archivemount

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- archivemount

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- archivemount
