From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stylua: 2.5.2 -> 2.6.0
Date: Mon, 19 Oct 2026 11:30:27 +0000
Message-ID: <575665.c6266174973@nixpkgs.nixlore.dev>
In-Reply-To: <575665@nixpkgs.nixlore.dev>
References: <575665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575665#issuecomment-6266174973
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575665`
Commit: [`91015b65814b14fe42dd5c2162f58cc93942a79f`](https://github.com/NixOS/nixpkgs/commit/91015b65814b14fe42dd5c2162f58cc93942a79f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/91015b65814b14fe42dd5c2162f58cc93942a79f..pull/575665/head))
Merge: [`776e9aa50fa4737297d88213719e737b41752cfa`](https://github.com/NixOS/nixpkgs/commit/776e9aa50fa4737297d88213719e737b41752cfa)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39244033955/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/82c2g6jd3gvyxws1yflb7vq3c3bwarzr-stylua-2.6.0 \
  /nix/store/13ynb36cisairrsqxiaw6llmyxsb5678-nixpkgs-pkgs-lib-format-tests \
  /nix/store/28lsl3n31wkzb0s2ldkqx2576xxvy6jb-pkgs-lib-formats-tests
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4gifi6dlwzcgpcl7ck53hiyxyhbgvhci-nixpkgs-pkgs-lib-format-tests \
  /nix/store/wqg0xqdvpr680jqd7x4jqaa55yp3pwii-stylua-2.6.0 \
  /nix/store/z90n0kd3q5v5ppd60s1i6pj5gphis1rl-pkgs-lib-formats-tests
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i0rh6ljah63zf0j3qpfrnn87932vgszx-stylua-2.6.0 \
  /nix/store/khjhs5qvxgn91yc1x97vawql8wbhr85v-pkgs-lib-formats-tests \
  /nix/store/jx3kjkkwc5jj3kvqglh4yhwwn1zqsf2y-nixpkgs-pkgs-lib-format-tests
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- stylua
- tests.pkgs-lib.formats
- tests.pkgs-lib.formats-tests

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- stylua
- tests.pkgs-lib.formats
- tests.pkgs-lib.formats-tests

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- stylua
- tests.pkgs-lib.formats
- tests.pkgs-lib.formats-tests
