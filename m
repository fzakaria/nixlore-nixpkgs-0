From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runpodctl: 3.1.0 -> 3.1.1
Date: Wed, 18 Nov 2026 18:34:09 +0000
Message-ID: <589969.c6987890942@nixpkgs.nixlore.dev>
In-Reply-To: <589969@nixpkgs.nixlore.dev>
References: <589969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589969#issuecomment-6987890942
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589969`
Commit: [`5cfe8c4d6f757f21fe2e8f6429bd494ca7fec6e7`](https://github.com/NixOS/nixpkgs/commit/5cfe8c4d6f757f21fe2e8f6429bd494ca7fec6e7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5cfe8c4d6f757f21fe2e8f6429bd494ca7fec6e7..pull/589969/head))
Merge: [`2c6141802794cc126a3065a3b95bbfb74e7869d9`](https://github.com/NixOS/nixpkgs/commit/2c6141802794cc126a3065a3b95bbfb74e7869d9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44369198182/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jnfqanpckh011gcvp92cr9jvgcjvffp2-runpodctl-3.1.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gvdaw03i8rsszg3hk6rkb8wcd8k6jppw-runpodctl-3.1.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- runpodctl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- runpodctl

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- runpodctl
