From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cilium-cli: 0.19.7 -> 0.20.3
Date: Fri, 23 Oct 2026 05:11:04 +0000
Message-ID: <557384.c6357903951@nixpkgs.nixlore.dev>
In-Reply-To: <557384@nixpkgs.nixlore.dev>
References: <557384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557384#issuecomment-6357903951
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 557384`
Commit: [`46508b8d776a51353c407a246f9b46ab66e7ab91`](https://github.com/NixOS/nixpkgs/commit/46508b8d776a51353c407a246f9b46ab66e7ab91) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/46508b8d776a51353c407a246f9b46ab66e7ab91..pull/557384/head))
Merge: [`91a9b05497fbdc55fde120317addb8937586f2fd`](https://github.com/NixOS/nixpkgs/commit/91a9b05497fbdc55fde120317addb8937586f2fd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39903461684/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0bn40jkqk7nrrnxgij7wj6hi4a2vzqfb-cilium-cli-0.20.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/arw57idzb5l1lmda2i1k7szmgr0d5hb4-cilium-cli-0.20.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b4j1smqgmsv7vf358jdq2sh3f8l5r8s5-cilium-cli-0.20.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cilium-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cilium-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cilium-cli
