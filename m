From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] serfdom: 0.10.2 -> 0.11.0
Date: Fri, 23 Oct 2026 20:58:22 +0000
Message-ID: <539422.c6374606930@nixpkgs.nixlore.dev>
In-Reply-To: <539422@nixpkgs.nixlore.dev>
References: <539422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539422#issuecomment-6374606930
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 539422`
Commit: [`886013209767f2f196cfccd35adf7d2488ccf0a2`](https://github.com/NixOS/nixpkgs/commit/886013209767f2f196cfccd35adf7d2488ccf0a2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/886013209767f2f196cfccd35adf7d2488ccf0a2..pull/539422/head))
Merge: [`ebfedc275e98913888e59a5a2982cc305f0a6c2d`](https://github.com/NixOS/nixpkgs/commit/ebfedc275e98913888e59a5a2982cc305f0a6c2d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40018913079/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xi1v42vf1f47d607qc24mahw5qpl7j0f-serf-0.11.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6w2yvs3m3086nplqhbppg4i1y7j4rzfh-serf-0.11.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s55mi5qx7164n759lczvh8f111kafz3k-serf-0.11.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- serfdom

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- serfdom

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- serfdom
