From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qownnotes: 26.11.5 -> 26.11.11
Date: Wed, 18 Nov 2026 19:02:56 +0000
Message-ID: <589963.c6988581706@nixpkgs.nixlore.dev>
In-Reply-To: <589963@nixpkgs.nixlore.dev>
References: <589963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589963#issuecomment-6988581706
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589963`
Commit: [`c946230c5c1fb7b6d4242f9cef33a8e65506f1ac`](https://github.com/NixOS/nixpkgs/commit/c946230c5c1fb7b6d4242f9cef33a8e65506f1ac) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c946230c5c1fb7b6d4242f9cef33a8e65506f1ac..pull/589963/head))
Merge: [`4ee4e3c8824b68398c880dd5c1b57bed66c9cbf7`](https://github.com/NixOS/nixpkgs/commit/4ee4e3c8824b68398c880dd5c1b57bed66c9cbf7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44370330208/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/iknpk6f4s0dm4jk06ybg0bd0f5yna0qj-qownnotes-26.11.11
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/iq44r7vsappa67rnk4vy3mgkbh4sb34r-qownnotes-26.11.11
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w5crqc8xm9lbh91whwknrywys6dpi81i-qownnotes-26.11.11
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- qownnotes

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- qownnotes

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- qownnotes
