From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapidraw: 1.6.5 -> 1.6.6
Date: Mon, 19 Oct 2026 15:28:10 +0000
Message-ID: <575762.c6270907374@nixpkgs.nixlore.dev>
In-Reply-To: <575762@nixpkgs.nixlore.dev>
References: <575762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575762#issuecomment-6270907374
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575762`
Commit: [`9234e7d49fcff62648aa927eec423871e23854df`](https://github.com/NixOS/nixpkgs/commit/9234e7d49fcff62648aa927eec423871e23854df) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9234e7d49fcff62648aa927eec423871e23854df..pull/575762/head))
Merge: [`e57e60d07d8deff52b8562f71f28ddc035d0b37f`](https://github.com/NixOS/nixpkgs/commit/e57e60d07d8deff52b8562f71f28ddc035d0b37f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39239886909/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hpg2lxrqrlfpbs4yg8y8fqppwrng7h48-rapidraw-1.6.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i3cmwpml34cj91bicx76a0x3rc3lx43j-rapidraw-1.6.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n9n40yqqcsxhz5z2ga1kgfq6wx3m4ain-rapidraw-1.6.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rapidraw

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rapidraw

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- rapidraw
