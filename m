From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.drf-pydantic: 2.9.2 -> 2.9.3
Date: Sat, 07 Nov 2026 08:04:28 +0000
Message-ID: <584195.c6704259629@nixpkgs.nixlore.dev>
In-Reply-To: <584195@nixpkgs.nixlore.dev>
References: <584195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584195#issuecomment-6704259629
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 584195`
Commit: [`7d7a8ce895a129c2866388d09c589876f1829f63`](https://github.com/NixOS/nixpkgs/commit/7d7a8ce895a129c2866388d09c589876f1829f63) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7d7a8ce895a129c2866388d09c589876f1829f63..pull/584195/head))
Merge: [`bcecc2058e8f18ead14674455e60ad2928a73d1d`](https://github.com/NixOS/nixpkgs/commit/bcecc2058e8f18ead14674455e60ad2928a73d1d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42353618154/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vn0nf24r5zpxwkmanc67gkdjaam7zd2w-python3.13-drf-pydantic-2.9.3-dist \
  /nix/store/ia4wmcppl8xqfqqf0msxs59i3ik3yr5h-python3.14-drf-pydantic-2.9.3-dist \
  /nix/store/r333smf341yw6g47wn0gzljmv0w1cyk6-python3.14-drf-pydantic-2.9.3 \
  /nix/store/26x20fb9syifivrcmwgal3mv6babbwm5-python3.13-drf-pydantic-2.9.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lh6j3af76jk762lhh98dmqk6fm3jpsks-python3.14-drf-pydantic-2.9.3-dist \
  /nix/store/8w6s8l32j8kihq92hd0l3hvp6q1xjqnc-python3.13-drf-pydantic-2.9.3 \
  /nix/store/75p6i8ads451l639j31vv0605b0c79kh-python3.13-drf-pydantic-2.9.3-dist \
  /nix/store/2p32saxv6b5ylyj6ys2qgsch8g7z0apf-python3.14-drf-pydantic-2.9.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q8ffbh6m34czs6r95bkz1l2h38rwwmw8-python3.14-drf-pydantic-2.9.3-dist \
  /nix/store/yg0pjgknnbah8v7y0jsn5k09wgrhvlsw-python3.14-drf-pydantic-2.9.3 \
  /nix/store/zn178bsagwn4v5nnshly8zlzyd5rnbmg-python3.13-drf-pydantic-2.9.3-dist \
  /nix/store/pz4g9gxvjavpdv8jfrzvbrn9pibv1q59-python3.13-drf-pydantic-2.9.3
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.drf-pydantic
- python314Packages.drf-pydantic

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.drf-pydantic
- python313Packages.drf-pydantic

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.drf-pydantic
- python314Packages.drf-pydantic
