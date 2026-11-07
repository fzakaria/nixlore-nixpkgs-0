From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kerbwolf: 0.4.0 -> 1.1.0
Date: Sat, 07 Nov 2026 08:26:39 +0000
Message-ID: <584148.c6704477747@nixpkgs.nixlore.dev>
In-Reply-To: <584148@nixpkgs.nixlore.dev>
References: <584148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584148#issuecomment-6704477747
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 584148`
Commit: [`f37c7c161caad45b20c8863cb2428e43b0523780`](https://github.com/NixOS/nixpkgs/commit/f37c7c161caad45b20c8863cb2428e43b0523780) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f37c7c161caad45b20c8863cb2428e43b0523780..pull/584148/head))
Merge: [`230cad769a928a54386984de9f54daa0b46374d4`](https://github.com/NixOS/nixpkgs/commit/230cad769a928a54386984de9f54daa0b46374d4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42355222046/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/11c3nzhyqfz28ilfxw6fvjm1jykjafpr-kerbwolf-1.1.0-dist \
  /nix/store/jy6lpkm4igbais386nlavyjqprid9p7h-kerbwolf-1.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3454414xbmw46za75rvzx4wzk4fmb17f-kerbwolf-1.1.0-dist \
  /nix/store/7xxfv5sk6414018k6ii93mb0lc3xlnri-kerbwolf-1.1.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g6nl0zg5n56jbl4aiz8nlxqb50zh81yg-kerbwolf-1.1.0 \
  /nix/store/g8rk7md3kh90riz8b728mjz6qaca2z6l-kerbwolf-1.1.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kerbwolf

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kerbwolf

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- kerbwolf
