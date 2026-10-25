From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plakar: 1.1.7 -> 1.1.8
Date: Sun, 25 Oct 2026 01:47:16 +0000
Message-ID: <576603.c6392111419@nixpkgs.nixlore.dev>
In-Reply-To: <576603@nixpkgs.nixlore.dev>
References: <576603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576603#issuecomment-6392111419
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 576603`
Commit: [`550632ef3c1ae298536fd078691222ec76d19ad7`](https://github.com/NixOS/nixpkgs/commit/550632ef3c1ae298536fd078691222ec76d19ad7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/550632ef3c1ae298536fd078691222ec76d19ad7..pull/576603/head))
Merge: [`2dc0d28446a9530d43ca4d7017ad9f94fa0733f2`](https://github.com/NixOS/nixpkgs/commit/2dc0d28446a9530d43ca4d7017ad9f94fa0733f2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40149963093/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/knb180mig4c1aabbdkwdg35xsifyx710-plakar-1.1.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7b9dksfyrmh8j5b6h6zmcvdiq4ay370a-plakar-1.1.8
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- plakar

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- plakar

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- plakar
