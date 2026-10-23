From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adminer: 5.5.1 -> 6.3.0
Date: Fri, 23 Oct 2026 12:30:46 +0000
Message-ID: <551703.c6364919719@nixpkgs.nixlore.dev>
In-Reply-To: <551703@nixpkgs.nixlore.dev>
References: <551703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551703#issuecomment-6364919719
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 551703`
Commit: [`34b3f4034c5ceac5c77e414204d5ea4af5c6e54c`](https://github.com/NixOS/nixpkgs/commit/34b3f4034c5ceac5c77e414204d5ea4af5c6e54c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/34b3f4034c5ceac5c77e414204d5ea4af5c6e54c..pull/551703/head))
Merge: [`bfe42bfbe7bcb728f7f59ad96b77cb67fb885816`](https://github.com/NixOS/nixpkgs/commit/bfe42bfbe7bcb728f7f59ad96b77cb67fb885816)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39953228764/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/iigav6vz5nxmsbry89jx5gfk3qdr8b29-adminer-6.1.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jxgn9dkv15cf55mspxph2c07cyf1887k-adminer-6.1.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/92yy7v03qn685xfqhxyh6qpg5fzicp05-adminer-6.1.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- adminer

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- adminer

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- adminer
