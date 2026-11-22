From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tomb: 2.13 -> 2.13.0
Date: Sun, 22 Nov 2026 08:09:04 +0000
Message-ID: <591531.c7076339815@nixpkgs.nixlore.dev>
In-Reply-To: <591531@nixpkgs.nixlore.dev>
References: <591531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591531#issuecomment-7076339815
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591531`
Commit: [`11c21d29b83b3b1792887464751ea72d58abe71c`](https://github.com/NixOS/nixpkgs/commit/11c21d29b83b3b1792887464751ea72d58abe71c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/11c21d29b83b3b1792887464751ea72d58abe71c..pull/591531/head))
Merge: [`a7f373cfd4743fc72892e21d3df4d92e4952e385`](https://github.com/NixOS/nixpkgs/commit/a7f373cfd4743fc72892e21d3df4d92e4952e385)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45001291084/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vz4gzk6k395mg8bdjakk3jj99grv04sj-pass-tomb-1.3 \
  /nix/store/aw6xn3pqb0wmcvh3m8b7fv5a5kwcmj45-tomb-2.13.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kq24wzqmbm4vrjnkpcmpnjjbrh0rlday-pass-tomb-1.3 \
  /nix/store/l3pfiwin7llldfd19y9amwv4ghg1zjs3-tomb-2.13.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- tomb
- passExtensions.pass-tomb

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- tomb
- passExtensions.pass-tomb
