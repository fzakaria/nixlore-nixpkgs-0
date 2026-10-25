From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apkid: 3.1.0 -> 3.2.0
Date: Sun, 25 Oct 2026 01:02:15 +0000
Message-ID: <577491.c6391713175@nixpkgs.nixlore.dev>
In-Reply-To: <577491@nixpkgs.nixlore.dev>
References: <577491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577491#issuecomment-6391713175
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 577491`
Commit: [`38376d5d55d8cb027a049d06d4260d1911cd6617`](https://github.com/NixOS/nixpkgs/commit/38376d5d55d8cb027a049d06d4260d1911cd6617) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/38376d5d55d8cb027a049d06d4260d1911cd6617..pull/577491/head))
Merge: [`4298f336185e3db77e551c4ca1c889c7794111be`](https://github.com/NixOS/nixpkgs/commit/4298f336185e3db77e551c4ca1c889c7794111be)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40145332927/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wl60z85pki2dk78y5168w3k3fiy2b375-apkid-3.2.0-dist \
  /nix/store/a3ni0rj34ar0p1g2sw7ghf7jx4w4yav4-apkid-3.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7wa9z6c01c6cdnf31svclk7spx14gr8c-apkid-3.2.0 \
  /nix/store/p2s26id1jl2ilq9kc1gb3crl4c03pjw2-apkid-3.2.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9h6bl0k5klv5r8pcwsybpkn2rs9rqm8y-apkid-3.2.0 \
  /nix/store/x4gc97wvfmqh7xj5sgxhhg643jbkm10x-apkid-3.2.0-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- mobsf

  :white_check_mark: 1 package built:

- apkid

---
### `aarch64-linux`

  :x: 1 package failed to build:

- mobsf

  :white_check_mark: 1 package built:

- apkid

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- apkid
