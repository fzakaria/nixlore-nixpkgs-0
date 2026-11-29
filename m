From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libredwg: 0.14 -> 0.15
Date: Sun, 29 Nov 2026 03:42:25 +0000
Message-ID: <594664.c7250210370@nixpkgs.nixlore.dev>
In-Reply-To: <594664@nixpkgs.nixlore.dev>
References: <594664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594664#issuecomment-7250210370
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594664`
Commit: [`3fda084f8c8a1bf186d9cace7da66d43b327bd86`](https://github.com/NixOS/nixpkgs/commit/3fda084f8c8a1bf186d9cace7da66d43b327bd86) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3fda084f8c8a1bf186d9cace7da66d43b327bd86..pull/594664/head))
Merge: [`e691015572daa07f765e9c22be7922c768e65b87`](https://github.com/NixOS/nixpkgs/commit/e691015572daa07f765e9c22be7922c768e65b87)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46207557834/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xbyfaydqzygsr3afbq4lj2mmb02ywybf-libredwg-0.15 \
  /nix/store/3kvz1wav7kdpmmfn9wpcvp97szvav7d3-libredwg-0.15 \
  /nix/store/npyar6jb66wjkdj1apn4nl3347s4384d-libredwg-0.15 \
  /nix/store/jivmpqrgi3af0z7krsxzx2jfdslqspy6-freecad-1.1.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7bygk0gbvxhc2pbpvv7jifbaqvlcr6zn-freecad-1.1.4 \
  /nix/store/27h9jflnfjg4r0qrj3z96d4nfdd3jwlf-libredwg-0.15 \
  /nix/store/fss15hy6pn72byghin2rnhfn1qgfhh0m-libredwg-0.15 \
  /nix/store/avmf2ipx42zhla64f9py3v1w1ngzb0f3-libredwg-0.15
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x19gnyg172jmyshbw4g9s71c2w402j4p-libredwg-0.15 \
  /nix/store/vgw5dcggc6j3f9v6zl75baxcj3hhyr7k-libredwg-0.15 \
  /nix/store/0i1s32hwx98z50xl4h6xrrnlii8w9jsk-libredwg-0.15
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- libredwg
- python314Packages.libredwg
- python313Packages.libredwg
- freecad

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- libredwg
- python314Packages.libredwg
- python313Packages.libredwg
- freecad

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- libredwg
- python313Packages.libredwg
- python314Packages.libredwg
