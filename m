From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pangolin-cli: 0.18.1 -> 0.23.0
Date: Fri, 30 Oct 2026 09:21:53 +0000
Message-ID: <579536.c6519371675@nixpkgs.nixlore.dev>
In-Reply-To: <579536@nixpkgs.nixlore.dev>
References: <579536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579536#issuecomment-6519371675
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579536`
Commit: [`8fd314273c140450c9fb1c02ec1be834ca475be4`](https://github.com/NixOS/nixpkgs/commit/8fd314273c140450c9fb1c02ec1be834ca475be4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8fd314273c140450c9fb1c02ec1be834ca475be4..pull/579536/head))
Merge: [`aec1a76e1fbbc18db59426b725e9f3dabb987568`](https://github.com/NixOS/nixpkgs/commit/aec1a76e1fbbc18db59426b725e9f3dabb987568)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41031067013/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5c3d659z0jnw2gbhsyiss62svi0lypkp-pangolin-cli-0.19.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ch11jwq8jw8qrj9vrawgybyqg71rdh9i-pangolin-cli-0.19.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sri48mb40m1wfs6y9faawh9a6n1d74ml-pangolin-cli-0.19.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pangolin-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pangolin-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- pangolin-cli
