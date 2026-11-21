From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corrode-scanner: 0.5.4 -> 0.6.0
Date: Sat, 21 Nov 2026 21:42:48 +0000
Message-ID: <591478.c7069666888@nixpkgs.nixlore.dev>
In-Reply-To: <591478@nixpkgs.nixlore.dev>
References: <591478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591478#issuecomment-7069666888
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591478`
Commit: [`0a99d96dec61d5a9eecb3d2fa14c54738f13ffaf`](https://github.com/NixOS/nixpkgs/commit/0a99d96dec61d5a9eecb3d2fa14c54738f13ffaf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0a99d96dec61d5a9eecb3d2fa14c54738f13ffaf..pull/591478/head))
Merge: [`cdadf5bc287fcff1fba0570b24eb6c341cb7aac8`](https://github.com/NixOS/nixpkgs/commit/cdadf5bc287fcff1fba0570b24eb6c341cb7aac8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44952283066/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z2lslcgabk8knxwp4652nk39zlshzl3a-corrode-scanner-0.6.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/si7rjp7k9snkmbh60dc67mfqi8blcrf1-corrode-scanner-0.6.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nia5z99svrxfcrsq921fb4sb3gag1f45-corrode-scanner-0.6.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- corrode-scanner

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- corrode-scanner

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- corrode-scanner
