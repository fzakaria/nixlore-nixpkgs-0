From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openntpd: 6.8p1 -> 7.9p1
Date: Fri, 30 Oct 2026 22:53:28 +0000
Message-ID: <538852.c6535205366@nixpkgs.nixlore.dev>
In-Reply-To: <538852@nixpkgs.nixlore.dev>
References: <538852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538852#issuecomment-6535205366
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 538852 --eval local`
Commit: [`5aa970298730491826e16db4527b22a84a54b9e7`](https://github.com/NixOS/nixpkgs/commit/5aa970298730491826e16db4527b22a84a54b9e7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5aa970298730491826e16db4527b22a84a54b9e7..pull/538852/head))
Merge: [`35987145c293c763547729a01572c658398f6b75`](https://github.com/NixOS/nixpkgs/commit/35987145c293c763547729a01572c658398f6b75)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41138739816/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g3s37w4a79icbg5j7r4g1y2wr5ic6zbw-openntpd-7.9p1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s8yvv82ijx1h4386764mmgi4l5ylqvgk-openntpd-7.9p1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fznzx83qfy5hwzn2178vxx5sbcx9g3kv-openntpd-7.9p1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- openntpd (openntpd_nixos)

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- openntpd (openntpd_nixos)

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- openntpd (openntpd_nixos)
