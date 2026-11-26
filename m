From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ejsonkms: 0.4.0 -> 0.4.1
Date: Thu, 26 Nov 2026 03:59:05 +0000
Message-ID: <592830.c7182192249@nixpkgs.nixlore.dev>
In-Reply-To: <592830@nixpkgs.nixlore.dev>
References: <592830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592830#issuecomment-7182192249
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592830`
Commit: [`3fa91813e791bae9641059f31106229cca292887`](https://github.com/NixOS/nixpkgs/commit/3fa91813e791bae9641059f31106229cca292887) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3fa91813e791bae9641059f31106229cca292887..pull/592830/head))
Merge: [`8b4004c4cd18197c11729b939eec280c904fa112`](https://github.com/NixOS/nixpkgs/commit/8b4004c4cd18197c11729b939eec280c904fa112)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45751540036/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2mj4v1cs2cxndygm4fpsvcmlw41sscga-ejsonkms-0.4.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/951x73xz8nghb2mglblz37kxv8cci2cq-ejsonkms-0.4.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7qjynyp3kn2wxmvjnwhw617qbpjd0wbl-ejsonkms-0.4.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ejsonkms

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ejsonkms

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ejsonkms
