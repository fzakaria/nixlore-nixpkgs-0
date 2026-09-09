From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gogh: 370 -> 1229
Date: Wed, 09 Sep 2026 06:36:22 +0000
Message-ID: <561504.c5597188848@nixpkgs.nixlore.dev>
In-Reply-To: <561504@nixpkgs.nixlore.dev>
References: <561504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561504#issuecomment-5597188848
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`07e0eb6`](https://github.com/Defelo/nixpkgs-review-gha/commit/07e0eb6c90413a67075ba425b609066fb7c5cc55))

Command: `nixpkgs-review pr 561504`
Commit: [`197fc9b7666ae94607654237696239d8ca11b9ea`](https://github.com/NixOS/nixpkgs/commit/197fc9b7666ae94607654237696239d8ca11b9ea) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/197fc9b7666ae94607654237696239d8ca11b9ea..pull/561504/head))
Merge: [`6e4c23f74850aab7c75b2088a1c273202117caaa`](https://github.com/NixOS/nixpkgs/commit/6e4c23f74850aab7c75b2088a1c273202117caaa)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/34319418081/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8gm42jg4v654wbpwl91lan31cm64jiwd-gogh-1229
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mlqxn3qcyj246vihk0zgifa7a4bf459f-gogh-1229
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a5h4j7hhwmalwix2n8zsmfl95x23zsnh-gogh-1229
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gogh

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gogh

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gogh
