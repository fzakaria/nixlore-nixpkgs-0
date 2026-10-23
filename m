From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toolhive: 0.43.0 -> 0.46.0
Date: Fri, 23 Oct 2026 06:49:10 +0000
Message-ID: <555923.c6359228060@nixpkgs.nixlore.dev>
In-Reply-To: <555923@nixpkgs.nixlore.dev>
References: <555923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555923#issuecomment-6359228060
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 555923`
Commit: [`8cdb82fa8c7dc6c2e02a38dab4052c23e01f5b66`](https://github.com/NixOS/nixpkgs/commit/8cdb82fa8c7dc6c2e02a38dab4052c23e01f5b66) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8cdb82fa8c7dc6c2e02a38dab4052c23e01f5b66..pull/555923/head))
Merge: [`ba77ea96f3eb9eab21cb9f9b1f2b0533dd35add4`](https://github.com/NixOS/nixpkgs/commit/ba77ea96f3eb9eab21cb9f9b1f2b0533dd35add4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39912703380/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vsaa9vyibikidb1fm7pqq3fzfc90ncqk-toolhive-0.46.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cavzb49fxzp8gbrb05gddafbvd9c4mdl-toolhive-0.46.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vph86pxjaxaz17s65zcfalabjwwg60bi-toolhive-0.46.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- toolhive

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- toolhive

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- toolhive
