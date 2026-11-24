From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openhue-cli: 0.25 -> 0.26
Date: Tue, 24 Nov 2026 05:40:14 +0000
Message-ID: <592282.c7123164169@nixpkgs.nixlore.dev>
In-Reply-To: <592282@nixpkgs.nixlore.dev>
References: <592282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592282#issuecomment-7123164169
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592282`
Commit: [`6638e61a63db7a8046199e6f10a3fc95360e9ad3`](https://github.com/NixOS/nixpkgs/commit/6638e61a63db7a8046199e6f10a3fc95360e9ad3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6638e61a63db7a8046199e6f10a3fc95360e9ad3..pull/592282/head))
Merge: [`1fe0e4963cb42d3753907533f9ee61d1c7de762d`](https://github.com/NixOS/nixpkgs/commit/1fe0e4963cb42d3753907533f9ee61d1c7de762d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45333783636/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3a6dhry0iw9rjvmvk33rr2a6nyznmx6c-openhue-cli-0.26
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2421m32i2by3avpa87vm8v6z0ip5zbdm-openhue-cli-0.26
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ldrpw9vxy3gbww4sdv02z1nap1wyvkik-openhue-cli-0.26
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- openhue-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- openhue-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- openhue-cli
