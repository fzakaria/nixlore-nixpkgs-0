From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtk: 1.2.0 -> 1.2.1
Date: Sun, 22 Nov 2026 10:11:20 +0000
Message-ID: <591482.c7077628959@nixpkgs.nixlore.dev>
In-Reply-To: <591482@nixpkgs.nixlore.dev>
References: <591482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591482#issuecomment-7077628959
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591482`
Commit: [`df9e76dd79a2d5f0f84421a00f9a5a389619515a`](https://github.com/NixOS/nixpkgs/commit/df9e76dd79a2d5f0f84421a00f9a5a389619515a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/df9e76dd79a2d5f0f84421a00f9a5a389619515a..pull/591482/head))
Merge: [`0d76a3c69d8fd8eda80c64e068aa9898fd92e038`](https://github.com/NixOS/nixpkgs/commit/0d76a3c69d8fd8eda80c64e068aa9898fd92e038)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45008478111/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/aixvv3syvibpd4w6a477hv6ksk4bx3wq-rtk-1.2.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lg1zbfjxisijszvfjai757i4ax0149vy-rtk-1.2.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y1xzg0d5z97zww5ai83a5wb1fim87xj8-rtk-1.2.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rtk

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rtk

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- rtk
