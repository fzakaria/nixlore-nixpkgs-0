From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stax: 0.102.2 -> 0.118.0
Date: Fri, 23 Oct 2026 12:09:44 +0000
Message-ID: <552571.c6364543383@nixpkgs.nixlore.dev>
In-Reply-To: <552571@nixpkgs.nixlore.dev>
References: <552571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552571#issuecomment-6364543383
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 552571`
Commit: [`9fd90907142a5291b70308cdef25258ce06c8b96`](https://github.com/NixOS/nixpkgs/commit/9fd90907142a5291b70308cdef25258ce06c8b96) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9fd90907142a5291b70308cdef25258ce06c8b96..pull/552571/head))
Merge: [`0f063c705868031bcee91b4bdaf91fa7a878b02f`](https://github.com/NixOS/nixpkgs/commit/0f063c705868031bcee91b4bdaf91fa7a878b02f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39948383263/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a0p04k53ch0hqrfsi9c749fdmwsq5s49-stax-0.116.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c5fv9liy3ms772a25g5mg7z1qvy07iv9-stax-0.116.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zqia2zf86rpw2f47aksm55g71bykw360-stax-0.116.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- stax

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- stax

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- stax
