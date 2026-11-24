From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.html2pdf4doc: 0.0.35 -> 0.1.0
Date: Tue, 24 Nov 2026 20:39:46 +0000
Message-ID: <592491.c7143887408@nixpkgs.nixlore.dev>
In-Reply-To: <592491@nixpkgs.nixlore.dev>
References: <592491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592491#issuecomment-7143887408
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592491`
Commit: [`8253a8d12f2692a9b82022fd9f9345c2ed35f41d`](https://github.com/NixOS/nixpkgs/commit/8253a8d12f2692a9b82022fd9f9345c2ed35f41d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8253a8d12f2692a9b82022fd9f9345c2ed35f41d..pull/592491/head))
Merge: [`9d9ebab0ae8a67eccb07c1a3401b345ea3879f0e`](https://github.com/NixOS/nixpkgs/commit/9d9ebab0ae8a67eccb07c1a3401b345ea3879f0e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45482738914/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wjbw4p2hc1h0asv8sq5vl269lirm7r9i-python3.14-html2pdf4doc-0.0.36 \
  /nix/store/j0v6bz11akl91lz1f3mghh0k7ynydgk6-python3.14-html2pdf4doc-0.0.36-dist \
  /nix/store/nmkap3crpvyzjqgwmjvi6b6rh1yvy0wj-python3.13-html2pdf4doc-0.0.36 \
  /nix/store/42xq25z48kzzl2v0l2g5wy71jlmml00b-python3.13-html2pdf4doc-0.0.36-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r9wk7bjpg9hxzdypm8pk1n4g8n8w1b2m-python3.13-html2pdf4doc-0.0.36-dist \
  /nix/store/cdy8gz3jrgkaaxyx97wwavzfps9dgrs5-python3.14-html2pdf4doc-0.0.36 \
  /nix/store/0dg1cdn9b9mfyiil3g4231ypybqqwksb-python3.13-html2pdf4doc-0.0.36 \
  /nix/store/lcpa6y24rjfmqpzs88xrkabbhqp250mc-python3.14-html2pdf4doc-0.0.36-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- strictdoc

  :white_check_mark: 2 packages built:

- python314Packages.html2pdf4doc
- python313Packages.html2pdf4doc

---
### `aarch64-linux`

  :x: 1 package failed to build:

- strictdoc

  :white_check_mark: 2 packages built:

- python313Packages.html2pdf4doc
- python314Packages.html2pdf4doc
