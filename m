From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-fonts: 0-unstable-2026-11-08 -> 0-unstable-2026-11-26
Date: Fri, 27 Nov 2026 03:58:07 +0000
Message-ID: <593931.c7209412755@nixpkgs.nixlore.dev>
In-Reply-To: <593931@nixpkgs.nixlore.dev>
References: <593931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593931#issuecomment-7209412755
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593931`
Commit: [`d2b41a979045989df92d99a7b4fd91a353b5ce3a`](https://github.com/NixOS/nixpkgs/commit/d2b41a979045989df92d99a7b4fd91a353b5ce3a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d2b41a979045989df92d99a7b4fd91a353b5ce3a..pull/593931/head))
Merge: [`d387777a271b860bf560d8247ad377cc49b6e0bd`](https://github.com/NixOS/nixpkgs/commit/d387777a271b860bf560d8247ad377cc49b6e0bd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45935634192/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3ghlacz68x5yawlfkpgggz5nm1m90ffq-linkwarden-2.16.2 \
  /nix/store/6i8w3a839bm1fsgkrpf0qxmr5xhx3b76-ricty-4.1.1 \
  /nix/store/fwnia57xb7zma08f1s68276fpmp1a7f5-bulwark-1.14.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mbqbxzdlw0vp4id5s2m8b70sq2khb15a-ricty-4.1.1 \
  /nix/store/9i7cqc8frviih2lgca5rvi2i5a5sff1n-bulwark-1.14.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w1rg91sj8fwqhnbr0rjh72caw0kkmqxi-bulwark-1.14.2 \
  /nix/store/3nxakk7zpdcv1qbn5f32y48h43a6101v-ricty-4.1.1
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- bulwark
- ricty
- linkwarden

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- ricty
- bulwark

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- bulwark
- ricty
