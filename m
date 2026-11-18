From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-powerline: 1.32.6 -> 1.34.0
Date: Wed, 18 Nov 2026 20:22:46 +0000
Message-ID: <589783.c6990540096@nixpkgs.nixlore.dev>
In-Reply-To: <589783@nixpkgs.nixlore.dev>
References: <589783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589783#issuecomment-6990540096
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589783`
Commit: [`d17830f6eca2c2ede1c552c9414b60f891974ad4`](https://github.com/NixOS/nixpkgs/commit/d17830f6eca2c2ede1c552c9414b60f891974ad4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d17830f6eca2c2ede1c552c9414b60f891974ad4..pull/589783/head))
Merge: [`0a8e5da1d950be6c1a8294176d69128a9f6dc0c4`](https://github.com/NixOS/nixpkgs/commit/0a8e5da1d950be6c1a8294176d69128a9f6dc0c4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44384270712/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ml8lr8aszkls56m93qy803aygzvlxn2c-claude-powerline-1.32.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jcazg252kck4czwpn3xd38z13q9slwnp-claude-powerline-1.32.8
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/96p3qhx5bvb142rwk8nb6sf9kfk1caq1-claude-powerline-1.32.8
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- claude-powerline

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- claude-powerline

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- claude-powerline
