From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.free-proxy: 1.2.3 -> 1.3.1
Date: Thu, 22 Oct 2026 18:01:49 +0000
Message-ID: <563036.c6347670943@nixpkgs.nixlore.dev>
In-Reply-To: <563036@nixpkgs.nixlore.dev>
References: <563036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563036#issuecomment-6347670943
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 563036`
Commit: [`f36224f4f79ce0f8534cd08e5ee8f416fd32e881`](https://github.com/NixOS/nixpkgs/commit/f36224f4f79ce0f8534cd08e5ee8f416fd32e881) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f36224f4f79ce0f8534cd08e5ee8f416fd32e881..pull/563036/head))
Merge: [`95fb2693116439af33cc5c18463fdbeec0bba1ed`](https://github.com/NixOS/nixpkgs/commit/95fb2693116439af33cc5c18463fdbeec0bba1ed)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39826275146/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3jlqcz7kj6hd8by9i7pg0kwhpakbsfmm-python3.14-free-proxy-1.3.0-dist \
  /nix/store/cjjnrxh40hz5v9dzgbxzm3rd6b1gc4m0-python3.14-free-proxy-1.3.0 \
  /nix/store/vnygk7359lwhx7mbqr9fkk636kjf5vlw-python3.13-free-proxy-1.3.0 \
  /nix/store/l53kw41xrwql2w4m52bxpbf6gimmi4vf-calibre-web-0.6.27 \
  /nix/store/wk86xi8hvv7dpqq2zvkgmyilnz1057p4-python3.14-scholarly-1.7.11-dist \
  /nix/store/wk667wa7l2z95zg03j4zlqn37a4jlly1-python3.13-free-proxy-1.3.0-dist \
  /nix/store/ggr8j6v3gjrwy6ivr99xfnvr10nfb78v-python3.13-scholarly-1.7.11-dist \
  /nix/store/0krqd51hlpapi1x3l6g0l8q3yagyh94r-python3.13-scholarly-1.7.11 \
  /nix/store/a3xgrf622zdn3ypfyxxx4gl1fjsqp4s9-python3.14-scholarly-1.7.11 \
  /nix/store/rfyv231vv3fgzj13j2yn76h1iy6yhnvl-calibre-web-0.6.27-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v5qqpkyw5h59k10vdzhrrlayczl0nz95-python3.14-scholarly-1.7.11 \
  /nix/store/4pgzhd0v5f5xb6nznh96biach3hpxb6k-calibre-web-0.6.27-dist \
  /nix/store/4llypw29kzjr4b36siy073mz22cz8p49-python3.14-free-proxy-1.3.0-dist \
  /nix/store/qzr6nghzm5jilmb160ln7x9kkvrgj4cp-python3.14-free-proxy-1.3.0 \
  /nix/store/znkip12gm8hawpbhrm9vf6dav0bm7a6c-calibre-web-0.6.27 \
  /nix/store/pwblq0ayzbhqpnw2b5xs81nv8kssr8is-python3.13-scholarly-1.7.11 \
  /nix/store/kpyf7mzfkvby1ipqycnl426ax46lf357-python3.14-scholarly-1.7.11-dist \
  /nix/store/pbflmab4fwh0wr4qajmxza3b9nr9fpgx-python3.13-free-proxy-1.3.0-dist \
  /nix/store/phnx4fk18b1dbbwgqyri5gnahl1w1fgx-python3.13-scholarly-1.7.11-dist \
  /nix/store/hy1gmkk6g1c3s82g3pryppz38zymp3ji-python3.13-free-proxy-1.3.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/06rcm0bv7rzac607pk7k71l4in4gknaj-python3.14-free-proxy-1.3.0-dist \
  /nix/store/4k8n9n7a7w2a9ikai012s91hnbm9k6c1-python3.13-free-proxy-1.3.0 \
  /nix/store/yq0bc1xk8naphq5a1lvska97qmlm5f2a-python3.13-free-proxy-1.3.0-dist \
  /nix/store/21zhdxm8x3s3inxmcm6abfqplncfcic0-python3.14-free-proxy-1.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.free-proxy
- python314Packages.free-proxy
- python314Packages.scholarly
- python313Packages.scholarly
- calibre-web

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.free-proxy
- python314Packages.free-proxy
- python314Packages.scholarly
- python313Packages.scholarly
- calibre-web

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- calibre-web
- python313Packages.scholarly
- python314Packages.scholarly

  :white_check_mark: 2 packages built:

- python313Packages.free-proxy
- python314Packages.free-proxy
