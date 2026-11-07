From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpac-unstable: 26.07.0-unstable-2026-08-04 -> 26.07.0-unstable-2026-11-06
Date: Sat, 07 Nov 2026 12:22:00 +0000
Message-ID: <518151.c6706875769@nixpkgs.nixlore.dev>
In-Reply-To: <518151@nixpkgs.nixlore.dev>
References: <518151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518151#issuecomment-6706875769
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 518151`
Commit: [`440d7a4e50133dcfb91a844486e13e784b4c04f2`](https://github.com/NixOS/nixpkgs/commit/440d7a4e50133dcfb91a844486e13e784b4c04f2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/440d7a4e50133dcfb91a844486e13e784b4c04f2..pull/518151/head))
Merge: [`9a614ebbbee15d949c6dd2afa8ce92cd65157b0f`](https://github.com/NixOS/nixpkgs/commit/9a614ebbbee15d949c6dd2afa8ce92cd65157b0f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42370498608/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dacig9x0b40cfdwblfdaxwylr6nb0072-gpac-26.07.0-unstable-2026-11-06
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ia8r0qqqw3rfpkz5i65bkqig7cj8bhpw-gpac-26.07.0-unstable-2026-11-06
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/75hdkydl9490pia6qq9rz9p4w3l7yyzi-gpac-26.07.0-unstable-2026-11-06
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gpac-unstable

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gpac-unstable

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gpac-unstable
