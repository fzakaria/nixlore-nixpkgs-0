From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bobby: 50.0.2 -> 51.0.2
Date: Thu, 22 Oct 2026 05:17:33 +0000
Message-ID: <573337.c6333340787@nixpkgs.nixlore.dev>
In-Reply-To: <573337@nixpkgs.nixlore.dev>
References: <573337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573337#issuecomment-6333340787
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 573337`
Commit: [`dbf841432098615f27c9e23107ea84ba78068791`](https://github.com/NixOS/nixpkgs/commit/dbf841432098615f27c9e23107ea84ba78068791) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dbf841432098615f27c9e23107ea84ba78068791..pull/573337/head))
Merge: [`0f55859ba3070aadb2ddc297dac65ce06c64f8c4`](https://github.com/NixOS/nixpkgs/commit/0f55859ba3070aadb2ddc297dac65ce06c64f8c4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39430848138/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/40y1c40jwcp5bmf27xv9r7m6v5hc7v7y-bobby-51.0.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a2hifca1yafxhkaylcnj73ycgwpndzgn-bobby-51.0.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/35xn7w4ka47vm1a8hhv6c09pcnm6jdsa-bobby-51.0.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- bobby

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- bobby

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- bobby
