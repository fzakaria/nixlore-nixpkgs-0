From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwts: 26.07.00 -> 26.09.00
Date: Wed, 21 Oct 2026 18:58:44 +0000
Message-ID: <568342.c6324077080@nixpkgs.nixlore.dev>
In-Reply-To: <568342@nixpkgs.nixlore.dev>
References: <568342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568342#issuecomment-6324077080
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 568342`
Commit: [`ae080cd75b1469ce205d6b5585e553908945abed`](https://github.com/NixOS/nixpkgs/commit/ae080cd75b1469ce205d6b5585e553908945abed) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ae080cd75b1469ce205d6b5585e553908945abed..pull/568342/head))
Merge: [`fc0b4c0db50477fbdcae35b70ecd601520a04a78`](https://github.com/NixOS/nixpkgs/commit/fc0b4c0db50477fbdcae35b70ecd601520a04a78)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39656153990/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/izh2y98a356mmy3c6lqdq7c8j2zprwpp-fwts-26.09.00
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j76gj9fhkiv0k72x5xbhv4qcyj505g5l-fwts-26.09.00
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fwts

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fwts

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
