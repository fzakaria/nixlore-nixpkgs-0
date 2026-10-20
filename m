From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firm: init at 0.5.0
Date: Tue, 20 Oct 2026 04:12:13 +0000
Message-ID: <454086.c6283195643@nixpkgs.nixlore.dev>
In-Reply-To: <454086@nixpkgs.nixlore.dev>
References: <454086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454086#issuecomment-6283195643
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 454086`
Commit: [`d1655a9e3b70c9309021a63e334b3c25d97b21b3`](https://github.com/NixOS/nixpkgs/commit/d1655a9e3b70c9309021a63e334b3c25d97b21b3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d1655a9e3b70c9309021a63e334b3c25d97b21b3..pull/454086/head))
Merge: [`1974f7303006f177c0b00c393e059cf1e16cc5a8`](https://github.com/NixOS/nixpkgs/commit/1974f7303006f177c0b00c393e059cf1e16cc5a8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39366523364/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7yylggb63153nrmw9hx69yb4ad6m9aiv-firm-0.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f200bnr38fdmca8qil9b0fs7y5ma3scx-firm-0.5.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6948nsyks5d4n0kkvd7fhxww0vh0wkd4-firm-0.5.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- firm

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- firm

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- firm
