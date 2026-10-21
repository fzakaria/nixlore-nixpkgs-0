From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydrogen: 1.2.6 -> 1.2.7
Date: Wed, 21 Oct 2026 11:52:39 +0000
Message-ID: <569571.c6315236846@nixpkgs.nixlore.dev>
In-Reply-To: <569571@nixpkgs.nixlore.dev>
References: <569571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569571#issuecomment-6315236846
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 569571`
Commit: [`925f2b6991afd0cc9d10f8942b9f6fb60dcf1d42`](https://github.com/NixOS/nixpkgs/commit/925f2b6991afd0cc9d10f8942b9f6fb60dcf1d42) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/925f2b6991afd0cc9d10f8942b9f6fb60dcf1d42..pull/569571/head))
Merge: [`785066ed4afb356996ff99a414b781ef12cf9faf`](https://github.com/NixOS/nixpkgs/commit/785066ed4afb356996ff99a414b781ef12cf9faf)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39594694817/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6zva2nznzp0d4i2gnhx1drm3gxx8b789-hydrogen-1.2.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dyq2clg7ljjzj4iz0vyr4zhykzbxq8f4-hydrogen-1.2.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hydrogen

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hydrogen

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
