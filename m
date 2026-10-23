From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coc-java: 1.26.1 -> 1.56.0
Date: Fri, 23 Oct 2026 03:36:32 +0000
Message-ID: <558556.c6356767139@nixpkgs.nixlore.dev>
In-Reply-To: <558556@nixpkgs.nixlore.dev>
References: <558556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558556#issuecomment-6356767139
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 558556`
Commit: [`2ec80b0711393ec90c3ab17ed9118e94ac0042f0`](https://github.com/NixOS/nixpkgs/commit/2ec80b0711393ec90c3ab17ed9118e94ac0042f0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2ec80b0711393ec90c3ab17ed9118e94ac0042f0..pull/558556/head))
Merge: [`cd347b2e50083a0f39db9e6048fb1a8427dff87b`](https://github.com/NixOS/nixpkgs/commit/cd347b2e50083a0f39db9e6048fb1a8427dff87b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39895505913/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x0f4yhg5hzmwxh6rhycsrjd1f9z3az81-vimplugin-coc-java-1.56.0 \
  /nix/store/rassj6pyfr1jr4n0dryljd2m62gfaxah-coc-java-1.56.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hp1k8p9xyycln0w884ds5v9s4wzjglvc-coc-java-1.56.0 \
  /nix/store/c2vfcmrbwvk5dh3r7jaw4knln71ysgsr-vimplugin-coc-java-1.56.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/blsszd4wi1rn2vcrlv4yrd2klgl0h5di-coc-java-1.56.0 \
  /nix/store/63gdq53sbc8p3kgcpa6yj4nbz89m7pgp-vimplugin-coc-java-1.56.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- vimPlugins.coc-java
- coc-java

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- coc-java
- vimPlugins.coc-java

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- coc-java
- vimPlugins.coc-java
