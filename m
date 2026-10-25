From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel-remote: 2.6.3 -> 2.6.4
Date: Sun, 25 Oct 2026 09:37:04 +0000
Message-ID: <578226.c6396030242@nixpkgs.nixlore.dev>
In-Reply-To: <578226@nixpkgs.nixlore.dev>
References: <578226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578226#issuecomment-6396030242
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578226`
Commit: [`de99eb84d82db99d1c8859731752197be089beec`](https://github.com/NixOS/nixpkgs/commit/de99eb84d82db99d1c8859731752197be089beec) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/de99eb84d82db99d1c8859731752197be089beec..pull/578226/head))
Merge: [`a1e5a73690a877779c4ecc4e41345e6720e9e8d1`](https://github.com/NixOS/nixpkgs/commit/a1e5a73690a877779c4ecc4e41345e6720e9e8d1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40180775379/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dxc68wsfns5mapmk7l9jcsqdl52ak621-bazel-remote-2.6.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6b75saz9a4yfis64iszdm558mw3y864a-bazel-remote-2.6.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8jgv0ih3ivyr0ryiz7pgdkj87whfxcy1-bazel-remote-2.6.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- bazel-remote

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- bazel-remote

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- bazel-remote
