From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wails: 2.16.0 -> 2.17.0
Date: Sun, 25 Oct 2026 00:11:21 +0000
Message-ID: <577467.c6391261318@nixpkgs.nixlore.dev>
In-Reply-To: <577467@nixpkgs.nixlore.dev>
References: <577467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577467#issuecomment-6391261318
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 577467`
Commit: [`2599ecf734c00d97cd8bd3715a59874f5a63b7ad`](https://github.com/NixOS/nixpkgs/commit/2599ecf734c00d97cd8bd3715a59874f5a63b7ad) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2599ecf734c00d97cd8bd3715a59874f5a63b7ad..pull/577467/head))
Merge: [`d42d48357cc3cacf38ebc19b571886f701b5dfec`](https://github.com/NixOS/nixpkgs/commit/d42d48357cc3cacf38ebc19b571886f701b5dfec)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40145290108/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ckpr1zc2p3b42sv1k843fkv8hqiw71ap-spotiflac-7.2.2 \
  /nix/store/8y6hjbjiqaijiv2cd36d2md4ihhk45a9-wails-2.17.0 \
  /nix/store/l9hd1f16arnj5mmk1y01bf0vacf7v0ks-satisfactorymodmanager-3.1.0 \
  /nix/store/ga4xyfd1gh94my5pkwkh75cxlk1rf08f-tiny-rdm-1.2.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/01ka22n5xhcxmjagf1c0aqh4yca2is9m-tiny-rdm-1.2.7 \
  /nix/store/q0vgy54vviciiznam97923zkinaqr432-spotiflac-7.2.2 \
  /nix/store/mh64ya25yxx9bm9sj0w67djdxxgkirz3-satisfactorymodmanager-3.1.0 \
  /nix/store/zm9kii6jpviszjwc77qw2g52wlil9dvn-wails-2.17.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vr60chskj9ni24bglckvn4lnsd9n33wr-wails-2.17.0
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- spotiflac
- wails
- satisfactorymodmanager
- tiny-rdm

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- spotiflac
- wails
- satisfactorymodmanager
- tiny-rdm

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- wails
