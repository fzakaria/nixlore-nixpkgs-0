From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tgpt: 2.15.0 -> 2.16.0
Date: Thu, 12 Nov 2026 15:25:28 +0000
Message-ID: <587193.c6827795715@nixpkgs.nixlore.dev>
In-Reply-To: <587193@nixpkgs.nixlore.dev>
References: <587193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587193#issuecomment-6827795715
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587193`
Commit: [`3b0c6ec582893cdb7d03fc3e67106b1bd52d6581`](https://github.com/NixOS/nixpkgs/commit/3b0c6ec582893cdb7d03fc3e67106b1bd52d6581) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3b0c6ec582893cdb7d03fc3e67106b1bd52d6581..pull/587193/head))
Merge: [`b44f64f158f29358de832e6465d17928b3483352`](https://github.com/NixOS/nixpkgs/commit/b44f64f158f29358de832e6465d17928b3483352)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43242107966/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/024qzwbd53j0hn71ac6bqjk5zhhajn4j-tgpt-2.16.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gwmxzir6k95933bdvf0833mpsr7gi3jh-tgpt-2.16.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tgpt

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tgpt

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- tgpt
