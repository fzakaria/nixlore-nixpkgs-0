From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] druid: 37.0.0 -> 39.0.0
Date: Thu, 22 Oct 2026 06:33:17 +0000
Message-ID: <569201.c6334395587@nixpkgs.nixlore.dev>
In-Reply-To: <569201@nixpkgs.nixlore.dev>
References: <569201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569201#issuecomment-6334395587
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 569201`
Commit: [`7b0a8b0800b2b4a32d81aed8d9aebdf8b4921947`](https://github.com/NixOS/nixpkgs/commit/7b0a8b0800b2b4a32d81aed8d9aebdf8b4921947) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7b0a8b0800b2b4a32d81aed8d9aebdf8b4921947..pull/569201/head))
Merge: [`3391d681b7e606eb5905ded08aabc9c791f08e50`](https://github.com/NixOS/nixpkgs/commit/3391d681b7e606eb5905ded08aabc9c791f08e50)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39620913644/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5dvzgx5p3lbayg1c6avcn53llyb1jwh5-apache-druid-38.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lnyv5hs497p6l43kqnkpyvmmxb77sixw-apache-druid-38.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/swvwsgw9vdm255xhxj08i392hfsk48ry-apache-druid-38.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- druid

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- druid

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- druid
