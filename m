From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] speakeasy-cli: 1.806.0 -> 1.814.2
Date: Fri, 20 Nov 2026 22:37:48 +0000
Message-ID: <590473.c7052320309@nixpkgs.nixlore.dev>
In-Reply-To: <590473@nixpkgs.nixlore.dev>
References: <590473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590473#issuecomment-7052320309
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261120223748.J5NMbYA_8QUCThHkODZNqC1ucrIzk8jpC1l8dgw8hC0@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590473`
Commit: [`4ea7ec0a8dea26a442d58bb3be714833254f7254`](https://github.com/NixOS/nixpkgs/commit/4ea7ec0a8dea26a442d58bb3be714833254f7254) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4ea7ec0a8dea26a442d58bb3be714833254f7254..pull/590473/head))
Merge: [`336e31ed495efb1dc2379b787216d7c2b500435f`](https://github.com/NixOS/nixpkgs/commit/336e31ed495efb1dc2379b787216d7c2b500435f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44829908269/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b4dgsbpxz610y87bh93k7a3gshp57wzr-speakeasy-cli-1.810.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n0c4971mhszyrkvd9xmam8bhx55hrgpz-speakeasy-cli-1.810.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fb1nwh1m0vraz9ipnimphvixzdzixr52-speakeasy-cli-1.810.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- speakeasy-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- speakeasy-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- speakeasy-cli
