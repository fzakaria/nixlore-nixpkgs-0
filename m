From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdlv: 1.16.0 -> 1.17.0
Date: Wed, 21 Oct 2026 23:37:04 +0000
Message-ID: <567305.c6328976778@nixpkgs.nixlore.dev>
In-Reply-To: <567305@nixpkgs.nixlore.dev>
References: <567305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567305#issuecomment-6328976778
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 567305`
Commit: [`f80697e76d61ed64ec6917f2b566e91097acca89`](https://github.com/NixOS/nixpkgs/commit/f80697e76d61ed64ec6917f2b566e91097acca89) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f80697e76d61ed64ec6917f2b566e91097acca89..pull/567305/head))
Merge: [`d4d4c97c1bfb02b0faa2d6b74c7c9c3803f99510`](https://github.com/NixOS/nixpkgs/commit/d4d4c97c1bfb02b0faa2d6b74c7c9c3803f99510)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39693849390/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ngk5s0bczj42ipvsiqp5rrjnv1larnyn-gdlv-1.17.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nqc3s0bimbmrna1qrs74npab8717wsqz-gdlv-1.17.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k8l8gq17086jyvr7gklf9sv1kr2qiwvz-gdlv-1.17.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gdlv

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gdlv

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gdlv
