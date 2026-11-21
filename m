From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fosrl-olm: 1.10.1 -> 1.10.2
Date: Sat, 21 Nov 2026 01:28:06 +0000
Message-ID: <590652.c7055128536@nixpkgs.nixlore.dev>
In-Reply-To: <590652@nixpkgs.nixlore.dev>
References: <590652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590652#issuecomment-7055128536
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590652`
Commit: [`38baf9a8b7fd04d99758a7eee612ad4643c5e06c`](https://github.com/NixOS/nixpkgs/commit/38baf9a8b7fd04d99758a7eee612ad4643c5e06c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/38baf9a8b7fd04d99758a7eee612ad4643c5e06c..pull/590652/head))
Merge: [`7cf7f1994701d4c6abb2255046baaf32c7397a8b`](https://github.com/NixOS/nixpkgs/commit/7cf7f1994701d4c6abb2255046baaf32c7397a8b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44824362668/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1x9svfsnn75s3fszxha8m4a3pzsl362x-olm-1.10.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xax13jk6c92dapasyh4wz8azylnh4571-olm-1.10.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fosrl-olm

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fosrl-olm

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- fosrl-olm
