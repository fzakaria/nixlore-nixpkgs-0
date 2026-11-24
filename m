From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lagrange: 2.0.3 -> 2.0.4
Date: Tue, 24 Nov 2026 05:05:38 +0000
Message-ID: <592332.c7122617014@nixpkgs.nixlore.dev>
In-Reply-To: <592332@nixpkgs.nixlore.dev>
References: <592332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592332#issuecomment-7122617014
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592332`
Commit: [`0cb2ddacbee3683d9433d0d7fd74ad532349636c`](https://github.com/NixOS/nixpkgs/commit/0cb2ddacbee3683d9433d0d7fd74ad532349636c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0cb2ddacbee3683d9433d0d7fd74ad532349636c..pull/592332/head))
Merge: [`c82f315b94c195d79c672d0a53cd97a7655ec024`](https://github.com/NixOS/nixpkgs/commit/c82f315b94c195d79c672d0a53cd97a7655ec024)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45329437466/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pqlf1mzn8incw8wjjav7dfzlkgajvqh6-lagrange-2.0.4 \
  /nix/store/csp2fc59whpkvdvzn3byam4vhkhvs9lk-lagrange-2.0.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zyj3l7pqi8psika6fcpdyh9h95159fq6-lagrange-2.0.4 \
  /nix/store/krb6kcbc9c2wax5drrzj2cjcx2yz7mmy-lagrange-2.0.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fmx4r5q5y4q4716dk504y8klffd3agik-lagrange-2.0.4 \
  /nix/store/xhxrfhhi6rajhkpvizy6a9sj02qpdlc4-lagrange-2.0.4
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- lagrange
- lagrange-tui

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- lagrange
- lagrange-tui

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- lagrange
- lagrange-tui
