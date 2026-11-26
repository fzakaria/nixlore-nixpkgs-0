From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitoxide: 0.61.0 -> 0.62.0
Date: Thu, 26 Nov 2026 04:25:14 +0000
Message-ID: <592778.c7182579032@nixpkgs.nixlore.dev>
In-Reply-To: <592778@nixpkgs.nixlore.dev>
References: <592778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592778#issuecomment-7182579032
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592778`
Commit: [`91d2155c8b1b7acf53e2d4568dd32edcf0738869`](https://github.com/NixOS/nixpkgs/commit/91d2155c8b1b7acf53e2d4568dd32edcf0738869) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/91d2155c8b1b7acf53e2d4568dd32edcf0738869..pull/592778/head))
Merge: [`6da176f9dacdcadd72e602240f3bf7436b4f2c79`](https://github.com/NixOS/nixpkgs/commit/6da176f9dacdcadd72e602240f3bf7436b4f2c79)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45753093506/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wr9382c0qrcf7lby6yrawyb82mklnvyd-gitoxide-0.62.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ri6xiyfjqg67cwaika1pbdbpz9awd4w4-gitoxide-0.62.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w0yqr511y68q3hl6kgazbw854azr8h8j-gitoxide-0.62.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gitoxide

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gitoxide

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gitoxide
