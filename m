From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsite: 0.6.0-unstable-2026-11-17 -> 0.7.0-unstable-2026-11-24
Date: Mon, 30 Nov 2026 00:03:11 +0000
Message-ID: <595207.c7264928075@nixpkgs.nixlore.dev>
In-Reply-To: <595207@nixpkgs.nixlore.dev>
References: <595207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595207#issuecomment-7264928075
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595207`
Commit: [`07d9e021aef3d900b1422981cd9651279c016bac`](https://github.com/NixOS/nixpkgs/commit/07d9e021aef3d900b1422981cd9651279c016bac) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/07d9e021aef3d900b1422981cd9651279c016bac..pull/595207/head))
Merge: [`0884c46c83d411c2a3a5630c19a36d9edf6c75b0`](https://github.com/NixOS/nixpkgs/commit/0884c46c83d411c2a3a5630c19a36d9edf6c75b0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46325865939/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1bwfkq8nw7f2d51ab20xi6s8gpqh35y5-pkgsite-0.7.0-unstable-2026-11-24
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jbzifai4qxxyybssww94d9splqqll690-pkgsite-0.7.0-unstable-2026-11-24
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3mbgsy6aaairywnrgn5ynmdwxcgxncrc-pkgsite-0.7.0-unstable-2026-11-24
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pkgsite

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pkgsite

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- pkgsite
