From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kaledis: 4.1.0 -> 4.1.1
Date: Sat, 14 Nov 2026 07:53:25 +0000
Message-ID: <587934.c6874134820@nixpkgs.nixlore.dev>
In-Reply-To: <587934@nixpkgs.nixlore.dev>
References: <587934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587934#issuecomment-6874134820
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587934`
Commit: [`5c048a1508dfa7c2429040413380f056566bbf0e`](https://github.com/NixOS/nixpkgs/commit/5c048a1508dfa7c2429040413380f056566bbf0e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5c048a1508dfa7c2429040413380f056566bbf0e..pull/587934/head))
Merge: [`cc083aaa0243e49fdd65a0ff91af32f60613469a`](https://github.com/NixOS/nixpkgs/commit/cc083aaa0243e49fdd65a0ff91af32f60613469a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43571290087/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rvghy3x9n61xmphw5lpmcayqcwd8lhbb-kaledis-4.1.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5zkvaif8mlbvgikzfwc0lb7ry3p6kwiw-kaledis-4.1.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kaledis

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- kaledis
