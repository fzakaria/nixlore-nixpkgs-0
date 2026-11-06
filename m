From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] okteto: 3.24.1 -> 3.25.0
Date: Fri, 06 Nov 2026 01:27:44 +0000
Message-ID: <583772.c6674202261@nixpkgs.nixlore.dev>
In-Reply-To: <583772@nixpkgs.nixlore.dev>
References: <583772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583772#issuecomment-6674202261
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583772`
Commit: [`e836411708b0b384828c79c4343cee8b555dcf2e`](https://github.com/NixOS/nixpkgs/commit/e836411708b0b384828c79c4343cee8b555dcf2e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e836411708b0b384828c79c4343cee8b555dcf2e..pull/583772/head))
Merge: [`b36434c31347ca66e8ac7386fbf3ffdbbc5b8318`](https://github.com/NixOS/nixpkgs/commit/b36434c31347ca66e8ac7386fbf3ffdbbc5b8318)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42141373479/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4lsndwqm7r3nl8lja0z9v62wnklkc4gb-okteto-3.25.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d9l8sqkxm8z1gdvpcnpn6cjl26fqxbqa-okteto-3.25.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- okteto

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- okteto

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- okteto
