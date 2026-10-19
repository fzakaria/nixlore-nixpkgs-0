From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopodder: 1.4.0 -> 1.4.1
Date: Mon, 19 Oct 2026 03:44:19 +0000
Message-ID: <575820.c6259180958@nixpkgs.nixlore.dev>
In-Reply-To: <575820@nixpkgs.nixlore.dev>
References: <575820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575820#issuecomment-6259180958
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575820`
Commit: [`5e8d04d6db84aa8afdd246355a7c7910ed4e4b78`](https://github.com/NixOS/nixpkgs/commit/5e8d04d6db84aa8afdd246355a7c7910ed4e4b78) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5e8d04d6db84aa8afdd246355a7c7910ed4e4b78..pull/575820/head))
Merge: [`8f23c07f260f5a8d3b91da458d89d6431f1e4a2b`](https://github.com/NixOS/nixpkgs/commit/8f23c07f260f5a8d3b91da458d89d6431f1e4a2b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39195477788/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3py7xpf91wpx4lj5qpz2nsr1g0hxzi7f-gopodder-1.4.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qv0fipi2l5xxmnmpcrlrlpjx5sr2izzh-gopodder-1.4.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a2ydynidnrq2z1gc8jiyb7n69bkrkwa3-gopodder-1.4.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gopodder

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gopodder

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gopodder
