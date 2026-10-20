From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysdig-cli-scanner: 1.30.1 -> 1.32.0
Date: Tue, 20 Oct 2026 05:18:42 +0000
Message-ID: <574792.c6283987790@nixpkgs.nixlore.dev>
In-Reply-To: <574792@nixpkgs.nixlore.dev>
References: <574792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574792#issuecomment-6283987790
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 574792`
Commit: [`efa1e7f7216aa102b6be5f00ee2611253f8fc0e9`](https://github.com/NixOS/nixpkgs/commit/efa1e7f7216aa102b6be5f00ee2611253f8fc0e9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/efa1e7f7216aa102b6be5f00ee2611253f8fc0e9..pull/574792/head))
Merge: [`3be7f848d15aa7706acf39a615c2eb0f3f52bd76`](https://github.com/NixOS/nixpkgs/commit/3be7f848d15aa7706acf39a615c2eb0f3f52bd76)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39373803540/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vj3ha7rk21k2zca997rsdmwsal94jqy3-sysdig-cli-scanner-1.30.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kjc6xv1zvrv92sj22mfx4sb20nf314r4-sysdig-cli-scanner-1.30.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wz92l5f39vjsd803xaa46b0qwlmmpj30-sysdig-cli-scanner-1.30.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sysdig-cli-scanner

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sysdig-cli-scanner

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- sysdig-cli-scanner
