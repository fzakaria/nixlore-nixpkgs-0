From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httrack: 3.50.3 -> 3.50.5
Date: Thu, 22 Oct 2026 17:12:13 +0000
Message-ID: <563876.c6346682507@nixpkgs.nixlore.dev>
In-Reply-To: <563876@nixpkgs.nixlore.dev>
References: <563876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563876#issuecomment-6346682507
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 563876`
Commit: [`8017368b02c551b45f3314ca7e276641f26ed411`](https://github.com/NixOS/nixpkgs/commit/8017368b02c551b45f3314ca7e276641f26ed411) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8017368b02c551b45f3314ca7e276641f26ed411..pull/563876/head))
Merge: [`13d2dff5ec9eb70dd7c1c83979d8087c0a46498e`](https://github.com/NixOS/nixpkgs/commit/13d2dff5ec9eb70dd7c1c83979d8087c0a46498e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39810829740/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/12pjjppha94kcz2mi2n89wkmsgi21qnk-httraqt-1.4.11 \
  /nix/store/wm6krr8ndr7i3z3japbyzpvsw01vf9j1-httrack-3.50.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qyy4cnfhnlip4l2vqd5d6h6lha3ck4xl-httraqt-1.4.11 \
  /nix/store/9w4nbsb116l6g199z1c32nvlnbwcfwwp-httrack-3.50.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ixsqln2l5js850hg1sgisjp6a92009jf-httrack-3.50.5
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- httrack
- httraqt

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- httrack
- httraqt

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- httrack
