From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coder: 2.38.6 -> 2.38.8
Date: Thu, 19 Nov 2026 00:13:36 +0000
Message-ID: <589376.c6995524375@nixpkgs.nixlore.dev>
In-Reply-To: <589376@nixpkgs.nixlore.dev>
References: <589376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589376#issuecomment-6995524375
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589376`
Commit: [`0dc416a5131c0351be439d64454bc9a4aaece1fa`](https://github.com/NixOS/nixpkgs/commit/0dc416a5131c0351be439d64454bc9a4aaece1fa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0dc416a5131c0351be439d64454bc9a4aaece1fa..pull/589376/head))
Merge: [`b843154e54d9d11fb114f9a39429a53c1756466b`](https://github.com/NixOS/nixpkgs/commit/b843154e54d9d11fb114f9a39429a53c1756466b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44417842403/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/88dz3b6dm92b35ika7vzkzvmcq94qlmi-coder-2.38.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h6afh9bflvqmisbmn73rqxgh0fp78gbh-coder-2.38.8
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gdw07qnha0j3y0zsy1qr61bv6gfx9016-coder-2.38.8
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- coder

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- coder

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- coder
