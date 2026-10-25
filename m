From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i2pd: 2.61.0 -> 3.0.0
Date: Sun, 25 Oct 2026 01:49:30 +0000
Message-ID: <576614.c6392131104@nixpkgs.nixlore.dev>
In-Reply-To: <576614@nixpkgs.nixlore.dev>
References: <576614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576614#issuecomment-6392131104
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 576614`
Commit: [`3b833f88cc61dd5a95370a564cd7e8e0abf1d35a`](https://github.com/NixOS/nixpkgs/commit/3b833f88cc61dd5a95370a564cd7e8e0abf1d35a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3b833f88cc61dd5a95370a564cd7e8e0abf1d35a..pull/576614/head))
Merge: [`c970f65636cc79d4502608f14f3e5af873e00ad9`](https://github.com/NixOS/nixpkgs/commit/c970f65636cc79d4502608f14f3e5af873e00ad9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40150004403/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6f30nah18rj41d2l81jxl3671836jgyz-i2pd-3.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x06qvcpfggibgnzrxnp52q89v8da4s62-i2pd-3.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4k4jszjjjwas6clklwx0a0hi7y9qf847-i2pd-3.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- i2pd

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- i2pd

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- i2pd
