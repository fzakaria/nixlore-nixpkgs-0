From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kapp: 0.66.0 -> 0.66.2
Date: Mon, 30 Nov 2026 00:28:14 +0000
Message-ID: <595103.c7265297039@nixpkgs.nixlore.dev>
In-Reply-To: <595103@nixpkgs.nixlore.dev>
References: <595103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595103#issuecomment-7265297039
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595103`
Commit: [`d82febfb3706b9b92764c38dc96743d79fa6420e`](https://github.com/NixOS/nixpkgs/commit/d82febfb3706b9b92764c38dc96743d79fa6420e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d82febfb3706b9b92764c38dc96743d79fa6420e..pull/595103/head))
Merge: [`ffac64ee9c4c17b5e820e8b8889074ef5461e715`](https://github.com/NixOS/nixpkgs/commit/ffac64ee9c4c17b5e820e8b8889074ef5461e715)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46328185062/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vd6ia15r8pfcrfq6gp0c22xs2gx05gc1-kapp-0.66.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5x8f7pygdc9xfr1948hvm01a4h527zp6-kapp-0.66.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2psn8jvim8vv8kgaq6jskpd4i43hlplm-kapp-0.66.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kapp

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kapp

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- kapp
