From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-cloudwatch-agent: 1.300074.0 -> 1.300074.1
Date: Tue, 03 Nov 2026 05:46:27 +0000
Message-ID: <582374.c6596458469@nixpkgs.nixlore.dev>
In-Reply-To: <582374@nixpkgs.nixlore.dev>
References: <582374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582374#issuecomment-6596458469
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582374`
Commit: [`e840400066fa930b0d1e0d021307da85567455b1`](https://github.com/NixOS/nixpkgs/commit/e840400066fa930b0d1e0d021307da85567455b1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e840400066fa930b0d1e0d021307da85567455b1..pull/582374/head))
Merge: [`ef659eccd385abc690feaa6f58a0e2c4a989d968`](https://github.com/NixOS/nixpkgs/commit/ef659eccd385abc690feaa6f58a0e2c4a989d968)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41583568315/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/61ivk6hn3pwq4fh5qjijpssd0m8gxqfc-amazon-cloudwatch-agent-1.300074.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x63k0ja3v9w3alg4jf8m90djqpdigxhr-amazon-cloudwatch-agent-1.300074.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cwa27hvrqp88qqhrwa3vg2zxx92ch2ri-amazon-cloudwatch-agent-1.300074.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- amazon-cloudwatch-agent

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- amazon-cloudwatch-agent

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- amazon-cloudwatch-agent
