From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-manager: 0-unstable-2026-08-06 -> 0-unstable-2026-11-09
Date: Fri, 23 Oct 2026 05:31:18 +0000
Message-ID: <557000.c6358161737@nixpkgs.nixlore.dev>
In-Reply-To: <557000@nixpkgs.nixlore.dev>
References: <557000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557000#issuecomment-6358161737
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 557000`
Commit: [`2ba04b58ab3c206fc6d8cd65eaf89d344158ff87`](https://github.com/NixOS/nixpkgs/commit/2ba04b58ab3c206fc6d8cd65eaf89d344158ff87) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2ba04b58ab3c206fc6d8cd65eaf89d344158ff87..pull/557000/head))
Merge: [`b23cbc3aa727a1d79aa4593a4242c3c00e1005e2`](https://github.com/NixOS/nixpkgs/commit/b23cbc3aa727a1d79aa4593a4242c3c00e1005e2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39905946374/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bc1g963xx6v5cp7ldhbfdsg80b1h05pf-home-manager-0-unstable-2026-10-06
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qn5r9372zppcb7cb8i18yb9jv8scqi1k-home-manager-0-unstable-2026-10-06
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ar625b3pw6a3260q49iqvlc0i3p87ikk-home-manager-0-unstable-2026-10-06
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- home-manager

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- home-manager

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- home-manager
