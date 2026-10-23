From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-ec2-utils: 2.2.0 -> 2.3.0
Date: Fri, 23 Oct 2026 02:37:14 +0000
Message-ID: <559320.c6356042639@nixpkgs.nixlore.dev>
In-Reply-To: <559320@nixpkgs.nixlore.dev>
References: <559320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559320#issuecomment-6356042639
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 559320`
Commit: [`1b78a00efbab02bcd6958aebdd391b606555598e`](https://github.com/NixOS/nixpkgs/commit/1b78a00efbab02bcd6958aebdd391b606555598e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1b78a00efbab02bcd6958aebdd391b606555598e..pull/559320/head))
Merge: [`42df6b163bed6a8d16fec7ccd8897523462d65c4`](https://github.com/NixOS/nixpkgs/commit/42df6b163bed6a8d16fec7ccd8897523462d65c4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39889927505/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5n43aac31jzb2rr065ms0gbc93dp565g-amazon-ec2-utils-2.3.0 \
  /nix/store/dyrpxj20jx90rjrn3n6khq9faslahr5d-amazon-ec2-utils-2.3.0-man
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w5in923wqyc59x3mxrihkmlfb982zxcy-amazon-ec2-utils-2.3.0-man \
  /nix/store/28j01pds9j1x00wcmgba1pzwqnzcxscc-amazon-ec2-utils-2.3.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/blg8d8pfaiylzxzqydgd0wvkh4mcq4ic-amazon-ec2-utils-2.3.0-man \
  /nix/store/bc69yf9lqm8qr4hiyxlif11knsglm4z4-amazon-ec2-utils-2.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- amazon-ec2-utils

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- amazon-ec2-utils

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- amazon-ec2-utils
