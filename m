From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bgutil-ytdlp-pot-provider: 2.0.0 -> 2.0.2
Date: Mon, 19 Oct 2026 12:54:53 +0000
Message-ID: <575589.c6267700868@nixpkgs.nixlore.dev>
In-Reply-To: <575589@nixpkgs.nixlore.dev>
References: <575589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575589#issuecomment-6267700868
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575589`
Commit: [`a1d45992cdd48b8fc2534acd200fe17ff8c7f88a`](https://github.com/NixOS/nixpkgs/commit/a1d45992cdd48b8fc2534acd200fe17ff8c7f88a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a1d45992cdd48b8fc2534acd200fe17ff8c7f88a..pull/575589/head))
Merge: [`614eba8bb342bf7fdca12c2583ef4d796eada9cf`](https://github.com/NixOS/nixpkgs/commit/614eba8bb342bf7fdca12c2583ef4d796eada9cf)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39246439879/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l0qw7idb9swjq0pznk0nkygshv765l07-python3.13-bgutil-ytdlp-pot-provider-2.0.2 \
  /nix/store/pzwxpg5ava3mmasrh6b80f9lyp6nxqsf-music-assistant-2.10.6 \
  /nix/store/zcqxxj60blvys4cxarfw5b2kyxs1xph7-python3.14-bgutil-ytdlp-pot-provider-2.0.2-dist \
  /nix/store/habg20cn3gyrjjkv5y89ddzf3isz33ch-python3.13-bgutil-ytdlp-pot-provider-2.0.2-dist \
  /nix/store/5xjprnck9d19n0lfg3jv1qcyzdhd46mi-music-assistant-2.10.6-dist \
  /nix/store/gq5m6v5lxqd1sl44n9gj9mv8a80jr4bp-python3.14-bgutil-ytdlp-pot-provider-2.0.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gvhr0xkrk5ai05ra6qxzxq9wf86jj0fs-python3.14-bgutil-ytdlp-pot-provider-2.0.2-dist \
  /nix/store/0gqjiic3xybbjw6h52w6hxycgnk4s6zs-python3.13-bgutil-ytdlp-pot-provider-2.0.2 \
  /nix/store/9i2ms77c1jmrd1hkccpalm0bk6z5b2mf-python3.14-bgutil-ytdlp-pot-provider-2.0.2 \
  /nix/store/m64cdql2a5ly5ksjnc7lwg7l64x3vl9c-python3.13-bgutil-ytdlp-pot-provider-2.0.2-dist \
  /nix/store/c1hvqc96m4sak4lbdvifapslfzkspcwi-music-assistant-2.10.6 \
  /nix/store/qj4xy8cy19zl4nm5ghpn14v3b16anrf5-music-assistant-2.10.6-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cbdl1i1ra2j8p909fmmzv4kkjgc7mdzh-python3.13-bgutil-ytdlp-pot-provider-2.0.2-dist \
  /nix/store/pj643ivi6cgsrly0gakxqg7ws5fmjm61-python3.13-bgutil-ytdlp-pot-provider-2.0.2 \
  /nix/store/j9d0g4jbc84lgg4x9cq7pjm7db33f37c-python3.14-bgutil-ytdlp-pot-provider-2.0.2-dist \
  /nix/store/9lax8y6hg803n2b692vjib48yflal46l-python3.14-bgutil-ytdlp-pot-provider-2.0.2
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.bgutil-ytdlp-pot-provider
- python313Packages.bgutil-ytdlp-pot-provider
- music-assistant

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.bgutil-ytdlp-pot-provider
- python313Packages.bgutil-ytdlp-pot-provider
- music-assistant

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.bgutil-ytdlp-pot-provider
- python314Packages.bgutil-ytdlp-pot-provider
