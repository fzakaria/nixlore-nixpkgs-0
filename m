From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muffet: 2.11.6 -> 2.11.7
Date: Sun, 25 Oct 2026 06:57:16 +0000
Message-ID: <578482.c6394619934@nixpkgs.nixlore.dev>
In-Reply-To: <578482@nixpkgs.nixlore.dev>
References: <578482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578482#issuecomment-6394619934
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578482`
Commit: [`bd0e369c7d6e0ad1ccfa58d90e861b285268c1da`](https://github.com/NixOS/nixpkgs/commit/bd0e369c7d6e0ad1ccfa58d90e861b285268c1da) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bd0e369c7d6e0ad1ccfa58d90e861b285268c1da..pull/578482/head))
Merge: [`efd9f70af9a8a1ae6525a8dd9cd19c246cd58b42`](https://github.com/NixOS/nixpkgs/commit/efd9f70af9a8a1ae6525a8dd9cd19c246cd58b42)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40169842263/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cksz1yz9i0hbpwf40vk6px9apxqj6n3m-muffet-2.11.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qrdf99kf0mhhg1myzhzany98788rpn4p-muffet-2.11.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ji97s42glmp14h65vb310j7vy5f11qga-muffet-2.11.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- muffet

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- muffet

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- muffet
