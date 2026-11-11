From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toxiproxy: 2.12.0 -> 2.13.0
Date: Wed, 11 Nov 2026 14:25:13 +0000
Message-ID: <584566.c6798425872@nixpkgs.nixlore.dev>
In-Reply-To: <584566@nixpkgs.nixlore.dev>
References: <584566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584566#issuecomment-6798425872
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 584566`
Commit: [`023d2e23fe6d706c65a4bf3129781d79cb913da6`](https://github.com/NixOS/nixpkgs/commit/023d2e23fe6d706c65a4bf3129781d79cb913da6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/023d2e23fe6d706c65a4bf3129781d79cb913da6..pull/584566/head))
Merge: [`40cfa9a4042481f4b7d584b5b602847392a13ec2`](https://github.com/NixOS/nixpkgs/commit/40cfa9a4042481f4b7d584b5b602847392a13ec2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43037320171/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/szkrk03dwb9795fzq4fi44wv888nqli1-toxiproxy-2.13.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/84wb9kjb43sgjsfrbqfi253d0vlha7qz-toxiproxy-2.13.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5wbbjk0cq00nxi5ncb16rimici23i7rf-toxiproxy-2.13.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- toxiproxy

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- toxiproxy

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- toxiproxy
