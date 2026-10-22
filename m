From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminal-toys: 0.8.0 -> 0.9.0
Date: Thu, 22 Oct 2026 19:31:41 +0000
Message-ID: <577216.c6349495359@nixpkgs.nixlore.dev>
In-Reply-To: <577216@nixpkgs.nixlore.dev>
References: <577216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577216#issuecomment-6349495359
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 577216`
Commit: [`2a34c6986bb01f4e93e52130ae5a0f6ae267d222`](https://github.com/NixOS/nixpkgs/commit/2a34c6986bb01f4e93e52130ae5a0f6ae267d222) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2a34c6986bb01f4e93e52130ae5a0f6ae267d222..pull/577216/head))
Merge: [`13c634aa43e9b73af26f96d7a240122a1d032cc1`](https://github.com/NixOS/nixpkgs/commit/13c634aa43e9b73af26f96d7a240122a1d032cc1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39839197386/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/clgb3zhl61b96qbinlw1px84im40nagb-terminal-toys-0.9.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qglflfqjz4yi4v2khxahjzw437ivhkq2-terminal-toys-0.9.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7nj232ax3wcmsdv19dwn60j5p77abbhc-terminal-toys-0.9.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- terminal-toys

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- terminal-toys

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- terminal-toys
