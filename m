From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] comrak: 1.0.0 -> 1.2.0
Date: Sun, 29 Nov 2026 00:16:47 +0000
Message-ID: <594733.c7248001939@nixpkgs.nixlore.dev>
In-Reply-To: <594733@nixpkgs.nixlore.dev>
References: <594733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594733#issuecomment-7248001939
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594733`
Commit: [`14aa5661475b580439978b22a1c834a6b9711cf7`](https://github.com/NixOS/nixpkgs/commit/14aa5661475b580439978b22a1c834a6b9711cf7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/14aa5661475b580439978b22a1c834a6b9711cf7..pull/594733/head))
Merge: [`b87ae4b4169bbabc037ce6e055a0e2071613b208`](https://github.com/NixOS/nixpkgs/commit/b87ae4b4169bbabc037ce6e055a0e2071613b208)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46204382261/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z98f57h3hh3sfwjvkf7n7ip9amd9s2wn-comrak-1.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nfvc9adglin1qsk353kdr4hib4jqlqh4-comrak-1.2.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6h7mj0gpdia6y4l50lqmi11v3mdw244q-comrak-1.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- comrak

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- comrak

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- comrak
