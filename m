From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_9: 9.2.0 -> 9.3.3
Date: Tue, 27 Oct 2026 23:42:49 +0000
Message-ID: <576696.c6456349648@nixpkgs.nixlore.dev>
In-Reply-To: <576696@nixpkgs.nixlore.dev>
References: <576696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576696#issuecomment-6456349648
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 576696`
Commit: [`f57e6b80c16429e01e68663140078691a592cb30`](https://github.com/NixOS/nixpkgs/commit/f57e6b80c16429e01e68663140078691a592cb30) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f57e6b80c16429e01e68663140078691a592cb30..pull/576696/head))
Merge: [`47ecc9d5496abaafe35d9ff65900bba4c9052d16`](https://github.com/NixOS/nixpkgs/commit/47ecc9d5496abaafe35d9ff65900bba4c9052d16)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40599634556/attempts/1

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

- emacs-mozc
- ibus-mozc (ibus-engines.mozc)
- fcitx5-mozc
- mozc
- mozc-ut
- fcitx5-mozc-ut
- ibus-engines.mozc-ut

  :white_check_mark: 1 package built:

- bazel_9

---
### `aarch64-linux`

  :x: 7 packages failed to build:

- emacs-mozc
- ibus-mozc (ibus-engines.mozc)
- fcitx5-mozc
- mozc
- mozc-ut
- fcitx5-mozc-ut
- ibus-engines.mozc-ut

  :white_check_mark: 1 package built:

- bazel_9

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- bazel_9
