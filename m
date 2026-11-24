From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libeconf: 0.8.6 -> 0.8.8
Date: Tue, 24 Nov 2026 04:20:04 +0000
Message-ID: <592387.c7121922283@nixpkgs.nixlore.dev>
In-Reply-To: <592387@nixpkgs.nixlore.dev>
References: <592387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592387#issuecomment-7121922283
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592387`
Commit: [`f4e0883dae77059242b77c3aef9c71f29ca931eb`](https://github.com/NixOS/nixpkgs/commit/f4e0883dae77059242b77c3aef9c71f29ca931eb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f4e0883dae77059242b77c3aef9c71f29ca931eb..pull/592387/head))
Merge: [`2363975dd2ba1896b8b5028f800d216f89576712`](https://github.com/NixOS/nixpkgs/commit/2363975dd2ba1896b8b5028f800d216f89576712)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45325245217/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/523m7895assfdydcsp56gylkgmdgj0gb-libeconf-0.8.8 \
  /nix/store/7q890rr38sj9kp5l1fnafzc6kkfgwycs-account-utils-1.4.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a3qavsilkg2d8iis1l330zk0zsk82gnl-libeconf-0.8.8 \
  /nix/store/sx6z4ma3g9w98hp0dd79j0x32kjfcwvz-account-utils-1.4.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y4li8phfqiz2g10kzmpvcxwgfral60y6-libeconf-0.8.8
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- libeconf
- account-utils

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- libeconf
- account-utils

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- libeconf
