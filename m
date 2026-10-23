From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-doc2readme: init at 0.7.3
Date: Fri, 23 Oct 2026 21:52:08 +0000
Message-ID: <431108.c6375477752@nixpkgs.nixlore.dev>
In-Reply-To: <431108@nixpkgs.nixlore.dev>
References: <431108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431108#issuecomment-6375477752
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 431108`
Commit: [`be04848410248acd9829ef9d6648a5095c121462`](https://github.com/NixOS/nixpkgs/commit/be04848410248acd9829ef9d6648a5095c121462) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/be04848410248acd9829ef9d6648a5095c121462..pull/431108/head))
Merge: [`4231e09bf32dc9b200bbd5408333f39a87e74009`](https://github.com/NixOS/nixpkgs/commit/4231e09bf32dc9b200bbd5408333f39a87e74009)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40028910099/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8dvj9w1fhsyr80yqj77an97z0mfzxhpx-cargo-doc2readme-0.7.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5sx4qvplckr8ri4njq8n5yndcwc17zag-cargo-doc2readme-0.7.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k3kiy5w8pdak492y31w750p8m07gjksy-cargo-doc2readme-0.7.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cargo-doc2readme

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cargo-doc2readme

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cargo-doc2readme
