From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upterm: 0.29.0 -> 0.39.0
Date: Thu, 22 Oct 2026 07:48:24 +0000
Message-ID: <568678.c6335601063@nixpkgs.nixlore.dev>
In-Reply-To: <568678@nixpkgs.nixlore.dev>
References: <568678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568678#issuecomment-6335601063
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 568678`
Commit: [`f424fcddd5c26b73468d5be106c9f17775e6191a`](https://github.com/NixOS/nixpkgs/commit/f424fcddd5c26b73468d5be106c9f17775e6191a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f424fcddd5c26b73468d5be106c9f17775e6191a..pull/568678/head))
Merge: [`13afbdc4cf519f4f3d829e6b2a56e46412e0b461`](https://github.com/NixOS/nixpkgs/commit/13afbdc4cf519f4f3d829e6b2a56e46412e0b461)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39640970257/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cnylrw9lz83s9p6hwg4q75l96cwan749-upterm-0.37.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2gcfvsjs891gpqaa02y8f82lxnvdmgvs-upterm-0.37.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hf09n00hn5z4nyyrprcgabp6zriy6smw-upterm-0.37.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- upterm

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- upterm

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- upterm
