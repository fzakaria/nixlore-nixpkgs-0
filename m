From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agru: 0.1.19 -> 0.4.0
Date: Fri, 23 Oct 2026 05:25:02 +0000
Message-ID: <557067.c6358081662@nixpkgs.nixlore.dev>
In-Reply-To: <557067@nixpkgs.nixlore.dev>
References: <557067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557067#issuecomment-6358081662
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 557067`
Commit: [`8b1a123af121e1a148b95720ff0504e48624c9b8`](https://github.com/NixOS/nixpkgs/commit/8b1a123af121e1a148b95720ff0504e48624c9b8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8b1a123af121e1a148b95720ff0504e48624c9b8..pull/557067/head))
Merge: [`c131246f7cea26224dbfe2c49f21f8dbe6cde400`](https://github.com/NixOS/nixpkgs/commit/c131246f7cea26224dbfe2c49f21f8dbe6cde400)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39905266704/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/07il64dpd44x8kl99nnyc78wwm6aqxbl-agru-0.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1jjm1819krq5z71ij134f77c8vfnxnfj-agru-0.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- agru

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- agru

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- agru
