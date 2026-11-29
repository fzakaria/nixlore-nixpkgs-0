From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qownnotes: 26.11.11 -> 26.11.17
Date: Sun, 29 Nov 2026 23:44:41 +0000
Message-ID: <595271.c7264692692@nixpkgs.nixlore.dev>
In-Reply-To: <595271@nixpkgs.nixlore.dev>
References: <595271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595271#issuecomment-7264692692
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595271`
Commit: [`6515cadfd831358a1094403df86702942213499d`](https://github.com/NixOS/nixpkgs/commit/6515cadfd831358a1094403df86702942213499d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6515cadfd831358a1094403df86702942213499d..pull/595271/head))
Merge: [`bee82c882695fd78434fd105465340748a3b3b87`](https://github.com/NixOS/nixpkgs/commit/bee82c882695fd78434fd105465340748a3b3b87)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46324052126/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bz1nhgyn3f00224zsa5jx5mv1d15zbq7-qownnotes-26.11.17
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f9wx4b9jpf2jlswz5v92p4f7xfrk3n8v-qownnotes-26.11.17
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dqa7zj031kn438x2yjz83b9wfxhwm1va-qownnotes-26.11.17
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
