From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tkrzw: 1.0.32 -> 1.0.34
Date: Thu, 22 Oct 2026 11:22:21 +0000
Message-ID: <565225.c6339518714@nixpkgs.nixlore.dev>
In-Reply-To: <565225@nixpkgs.nixlore.dev>
References: <565225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565225#issuecomment-6339518714
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 565225`
Commit: [`14888f03fd45684e6efd5d9248189023332df239`](https://github.com/NixOS/nixpkgs/commit/14888f03fd45684e6efd5d9248189023332df239) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/14888f03fd45684e6efd5d9248189023332df239..pull/565225/head))
Merge: [`4b50785c1ee6aecef459798d0f84b1385d89d3af`](https://github.com/NixOS/nixpkgs/commit/4b50785c1ee6aecef459798d0f84b1385d89d3af)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39768259211/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gs6iahfhrxq23s0rf98ds6sidq0kk453-tkrzw-1.0.34
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1qs0l7jsn7c7vzn20bgwfdidwr7wy15y-tkrzw-1.0.34
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jg1zi4vqlr4a37lghywq0kzrx33lafbq-tkrzw-1.0.34
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tkrzw

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tkrzw

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tkrzw
