From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_9: 9.2.0 -> 9.3.3
Date: Sat, 31 Oct 2026 05:46:34 +0000
Message-ID: <576696.c6539720176@nixpkgs.nixlore.dev>
In-Reply-To: <576696@nixpkgs.nixlore.dev>
References: <576696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576696#issuecomment-6539720176
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 576696`
Commit: [`54903e50665a79c14eca8d19c3f1fe25c662f152`](https://github.com/NixOS/nixpkgs/commit/54903e50665a79c14eca8d19c3f1fe25c662f152) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/54903e50665a79c14eca8d19c3f1fe25c662f152..pull/576696/head))
Merge: [`d500ddd7235cfcc773b6df3571d3a50ed35ccb49`](https://github.com/NixOS/nixpkgs/commit/d500ddd7235cfcc773b6df3571d3a50ed35ccb49)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41172277516/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2dcdvh6xzgpgmi30fy9drrg4gfy29g39-bazel-9.3.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/201zdlyd0ba5gn8xf4dg12gvzxzaszb1-bazel-9.3.1
```
---
### `x86_64-linux`

  :x: 7 packages failed to build:

- fcitx5-mozc
- ibus-mozc (ibus-engines.mozc)
- ibus-engines.mozc-ut
- mozc
- mozc-ut
- emacs-mozc
- fcitx5-mozc-ut

  :white_check_mark: 1 package built:

- bazel_9

---
### `aarch64-linux`

  :x: 7 packages failed to build:

- fcitx5-mozc
- emacs-mozc
- fcitx5-mozc-ut
- ibus-mozc (ibus-engines.mozc)
- mozc
- mozc-ut
- ibus-engines.mozc-ut

  :white_check_mark: 1 package built:

- bazel_9

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- bazel_9
