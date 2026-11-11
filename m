From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rider: 2026.2.4 -> 2026.2.4.1
Date: Wed, 11 Nov 2026 12:28:47 +0000
Message-ID: <585981.c6795822181@nixpkgs.nixlore.dev>
In-Reply-To: <585981@nixpkgs.nixlore.dev>
References: <585981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585981#issuecomment-6795822181
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 585981`
Commit: [`d14c5018f899c46e0b1d29c1e6f2af95d480e193`](https://github.com/NixOS/nixpkgs/commit/d14c5018f899c46e0b1d29c1e6f2af95d480e193) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d14c5018f899c46e0b1d29c1e6f2af95d480e193..pull/585981/head))
Merge: [`84565993b2d96f88048fc6ddc6b62c225f1cd145`](https://github.com/NixOS/nixpkgs/commit/84565993b2d96f88048fc6ddc6b62c225f1cd145)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43018714335/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fpkd7dc8989lvhvcdcx6g3b0n3v88v01-rider-2026.2.4.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ac9qd6y45ynvxk0n5nkpq7rc725hvfj5-rider-2026.2.4.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fscw7qi5an48b0l7ri4qwb3k9f8xaffs-rider-2026.2.4.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rider

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rider

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- rider
