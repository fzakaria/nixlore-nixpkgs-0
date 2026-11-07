From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papermc: 26.3-223 -> 26.3-244
Date: Sat, 07 Nov 2026 06:56:45 +0000
Message-ID: <584271.c6703628281@nixpkgs.nixlore.dev>
In-Reply-To: <584271@nixpkgs.nixlore.dev>
References: <584271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584271#issuecomment-6703628281
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 584271`
Commit: [`43a9853c1816cf2e94ce72daf308d790fb8f3344`](https://github.com/NixOS/nixpkgs/commit/43a9853c1816cf2e94ce72daf308d790fb8f3344) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/43a9853c1816cf2e94ce72daf308d790fb8f3344..pull/584271/head))
Merge: [`2977c3caa06b029271f9c0a9038148ddfd2c436d`](https://github.com/NixOS/nixpkgs/commit/2977c3caa06b029271f9c0a9038148ddfd2c436d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42348732711/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r3fa8hjzy5r74qnw2advx6369hnvlijv-papermc-26.3-244
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cb0n3hp3ways7mxwfpkxjiypfgqqli2l-papermc-26.3-244
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cxk0rllblmr1wv473d63mib116c2kqnv-papermc-26.3-244
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- papermc (papermcServers.papermc-26_3, papermcServers.papermc)

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- papermc (papermcServers.papermc, papermcServers.papermc-26_3)

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- papermc (papermcServers.papermc, papermcServers.papermc-26_3)
