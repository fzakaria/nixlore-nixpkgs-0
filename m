From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] http-nu: 0.17.2 -> 0.18.4
Date: Thu, 22 Oct 2026 11:06:46 +0000
Message-ID: <568483.c6339232905@nixpkgs.nixlore.dev>
In-Reply-To: <568483@nixpkgs.nixlore.dev>
References: <568483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568483#issuecomment-6339232905
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 568483`
Commit: [`fdbfd719f58bc29dcb24c0767c7a3867eac9e9b9`](https://github.com/NixOS/nixpkgs/commit/fdbfd719f58bc29dcb24c0767c7a3867eac9e9b9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fdbfd719f58bc29dcb24c0767c7a3867eac9e9b9..pull/568483/head))
Merge: [`2d24c91651a94fb70415a7c77cc995b67a165379`](https://github.com/NixOS/nixpkgs/commit/2d24c91651a94fb70415a7c77cc995b67a165379)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39649762024/attempts/3

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k8k01fr0ick8yffs1wyk6gr3wgrcdl4g-http-nu-0.18.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7xkcdvwsghwsny2dgmi3sk4g4g99m17z-http-nu-0.18.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kv4n5ki5sbng7zrirv8gnlqdrd1h72zw-http-nu-0.18.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- http-nu

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- http-nu

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- http-nu
