From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iir1: 1.10.0 -> 1.11.1
Date: Wed, 04 Nov 2026 08:14:55 +0000
Message-ID: <577159.c6626022033@nixpkgs.nixlore.dev>
In-Reply-To: <577159@nixpkgs.nixlore.dev>
References: <577159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577159#issuecomment-6626022033
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 577159`
Commit: [`0dd7804b67b70817cc3060f7c7e88f2eee130298`](https://github.com/NixOS/nixpkgs/commit/0dd7804b67b70817cc3060f7c7e88f2eee130298) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0dd7804b67b70817cc3060f7c7e88f2eee130298..pull/577159/head))
Merge: [`1319747355a52359165026ad3eba26b6825a6fd8`](https://github.com/NixOS/nixpkgs/commit/1319747355a52359165026ad3eba26b6825a6fd8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41796920916/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zv84b3kznrigqa2yn4i8n6n4yr59gvdy-dosbox-staging-0.82.2 \
  /nix/store/07nwgr5nckwc27n8m4p7q4y96i05683c-iir1-1.11.1 \
  /nix/store/mi2zbq92lc6675yjrlfz1bfdgnrnzq87-dosbox-staging-0.82.2-man
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kp06ffcn05hphf112nwyp8hi9v73nplc-iir1-1.11.1 \
  /nix/store/dsbzlw50kgqmlj3mjvg7x9chvvx9y9ka-dosbox-staging-0.82.2-man \
  /nix/store/95ky68wnnah603lvngrilr3m5ddhmvas-dosbox-staging-0.82.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h95zsqb4k8dyq3nx1p18lm4rqfkbxlja-iir1-1.11.1 \
  /nix/store/4f6d0jll6phhjmlzpjvcbb2bnib4chgg-dosbox-staging-0.82.2 \
  /nix/store/vcnzm3300mxnxp8sv4l6m299i5bf7xqq-dosbox-staging-0.82.2-man
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- iir1
- dosbox-staging

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- iir1
- dosbox-staging

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- dosbox-staging
- iir1
