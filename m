From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brutespray: 2.7.3 -> 2.7.7
Date: Tue, 24 Nov 2026 21:29:28 +0000
Message-ID: <592518.c7144999147@nixpkgs.nixlore.dev>
In-Reply-To: <592518@nixpkgs.nixlore.dev>
References: <592518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592518#issuecomment-7144999147
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592518`
Commit: [`2967f5d9aea1a23899a0362ce5cf56b1cd3ad596`](https://github.com/NixOS/nixpkgs/commit/2967f5d9aea1a23899a0362ce5cf56b1cd3ad596) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2967f5d9aea1a23899a0362ce5cf56b1cd3ad596..pull/592518/head))
Merge: [`914cac75273c5fe4c3e3949db3c935c0962bc4ce`](https://github.com/NixOS/nixpkgs/commit/914cac75273c5fe4c3e3949db3c935c0962bc4ce)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45488926975/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fmac73waz02wg753a4jmvnzxcycaax1c-brutespray-2.7.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ajiaqhn4a9xhjp18vhmndi9z4d5cmqwy-brutespray-2.7.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- brutespray

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- brutespray

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- brutespray
