From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytdownloader: 4.1.0 -> 4.2.0
Date: Thu, 26 Nov 2026 01:56:37 +0000
Message-ID: <593214.c7180303999@nixpkgs.nixlore.dev>
In-Reply-To: <593214@nixpkgs.nixlore.dev>
References: <593214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593214#issuecomment-7180303999
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593214`
Commit: [`820096625e537381541fb7f5748d1332d72fb3e9`](https://github.com/NixOS/nixpkgs/commit/820096625e537381541fb7f5748d1332d72fb3e9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/820096625e537381541fb7f5748d1332d72fb3e9..pull/593214/head))
Merge: [`61b84aa7fe92502503df5c5d3e0432ce9b76398a`](https://github.com/NixOS/nixpkgs/commit/61b84aa7fe92502503df5c5d3e0432ce9b76398a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45738504047/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/by2m04nqxw6vwkxvbpsywal4i00i8cyn-ytDownloader-4.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5cnlbbd20x6h9ygazh78fn6y67kpb5hq-ytDownloader-4.2.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pazhnh382606h9y55f1fn8s8f111yxs2-ytDownloader-4.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ytdownloader

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ytdownloader

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ytdownloader
