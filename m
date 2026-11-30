From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] algia: 0.0.139 -> 0.0.141
Date: Mon, 30 Nov 2026 00:21:50 +0000
Message-ID: <595137.c7265202526@nixpkgs.nixlore.dev>
In-Reply-To: <595137@nixpkgs.nixlore.dev>
References: <595137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595137#issuecomment-7265202526
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595137`
Commit: [`f36b7577988013285b2d467c68b9619604a0b3ea`](https://github.com/NixOS/nixpkgs/commit/f36b7577988013285b2d467c68b9619604a0b3ea) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f36b7577988013285b2d467c68b9619604a0b3ea..pull/595137/head))
Merge: [`ffedb4f37daa86b051291011cd9edac327f967e5`](https://github.com/NixOS/nixpkgs/commit/ffedb4f37daa86b051291011cd9edac327f967e5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46327654136/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vcqv4z4f33rpv56n0bb1c6jakl3wc73k-algia-0.0.141
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zfy7j2dfn1cj14yj9d6rzxss9ha8zm7c-algia-0.0.141
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ddw3dm86bm1qxqfxf5xigph1da0j284k-algia-0.0.141
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- algia

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- algia

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- algia
