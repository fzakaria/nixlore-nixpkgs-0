From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] traccar: 6.16.0 -> 6.17.0
Date: Wed, 11 Nov 2026 11:05:52 +0000
Message-ID: <586469.c6794145125@nixpkgs.nixlore.dev>
In-Reply-To: <586469@nixpkgs.nixlore.dev>
References: <586469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586469#issuecomment-6794145125
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586469`
Commit: [`1f9c8e4f124a2f7d6988624d5fe4a38ff7bd0e4b`](https://github.com/NixOS/nixpkgs/commit/1f9c8e4f124a2f7d6988624d5fe4a38ff7bd0e4b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1f9c8e4f124a2f7d6988624d5fe4a38ff7bd0e4b..pull/586469/head))
Merge: [`705a36f6b1827e40c13d0d7cf62d53d51cae3a31`](https://github.com/NixOS/nixpkgs/commit/705a36f6b1827e40c13d0d7cf62d53d51cae3a31)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43008368375/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xs51h0vks4v29gcfmn839jx2lfzdlmln-traccar-6.17.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1pjvb745m0rs53vk72aj8pyrsga0qc93-traccar-6.17.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- traccar

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- traccar

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- traccar
