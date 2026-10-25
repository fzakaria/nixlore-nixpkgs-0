From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipekit: 6.65.5 -> 8.6.1
Date: Sun, 25 Oct 2026 04:36:36 +0000
Message-ID: <530202.c6393503310@nixpkgs.nixlore.dev>
In-Reply-To: <530202@nixpkgs.nixlore.dev>
References: <530202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530202#issuecomment-6393503310
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 530202`
Commit: [`1e1eb3a8c9b1f84c6161422bf4fe3f6deed2886e`](https://github.com/NixOS/nixpkgs/commit/1e1eb3a8c9b1f84c6161422bf4fe3f6deed2886e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1e1eb3a8c9b1f84c6161422bf4fe3f6deed2886e..pull/530202/head))
Merge: [`13052447e07e1e165995ad41b61a10df5fd9ec4c`](https://github.com/NixOS/nixpkgs/commit/13052447e07e1e165995ad41b61a10df5fd9ec4c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40162393713/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j6i6ybzgvhf1ds2ynr1bjvg0z3bna0vz-pipekit-8.5.8
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pipekit

---
### `aarch64-linux`

  :x: 1 package failed to build:

- pipekit
