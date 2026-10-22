From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sof-firmware: 2025.12.2 -> 2026.09.2
Date: Thu, 22 Oct 2026 11:29:52 +0000
Message-ID: <565086.c6339654011@nixpkgs.nixlore.dev>
In-Reply-To: <565086@nixpkgs.nixlore.dev>
References: <565086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565086#issuecomment-6339654011
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 565086`
Commit: [`92e8827235961fbe2fbb9a75f8ce8f11abaf9f9c`](https://github.com/NixOS/nixpkgs/commit/92e8827235961fbe2fbb9a75f8ce8f11abaf9f9c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/92e8827235961fbe2fbb9a75f8ce8f11abaf9f9c..pull/565086/head))
Merge: [`98a4d347f4f8d56acd63bef86510885d8ccb6270`](https://github.com/NixOS/nixpkgs/commit/98a4d347f4f8d56acd63bef86510885d8ccb6270)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39769754155/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pa0wjl3xqz91m6fnriak6lx42q1hfbgp-sof-firmware-2026.09.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ni0ffabf1hpx7vimi7ln0d1hy622bh87-sof-firmware-2026.09.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sof-firmware

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sof-firmware

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
