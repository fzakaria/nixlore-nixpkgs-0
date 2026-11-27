From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grav_2: 2.2.29 -> 2.2.35
Date: Fri, 27 Nov 2026 22:38:30 +0000
Message-ID: <594286.c7229496890@nixpkgs.nixlore.dev>
In-Reply-To: <594286@nixpkgs.nixlore.dev>
References: <594286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594286#issuecomment-7229496890
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594286`
Commit: [`e09dd43e78bced80bb9aba4d785a85416186eb8a`](https://github.com/NixOS/nixpkgs/commit/e09dd43e78bced80bb9aba4d785a85416186eb8a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e09dd43e78bced80bb9aba4d785a85416186eb8a..pull/594286/head))
Merge: [`6fe27733cd30d572fa5dd2fc6f5547982d1d449b`](https://github.com/NixOS/nixpkgs/commit/6fe27733cd30d572fa5dd2fc6f5547982d1d449b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46076871187/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m7w8pqzjiz81gj6c8mg9ah0qh4s7iiyf-grav-2.2.35
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zjfs2lfsmw616nc0bi1d0k822hhnn7iq-grav-2.2.35
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8w3vbxjj18z6add8lpqc1kzx5yrn4dvp-grav-2.2.35
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- grav_2

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- grav_2

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- grav_2
