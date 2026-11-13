From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wakatime-cli: 2.26.15 -> 2.28.4
Date: Fri, 13 Nov 2026 08:23:44 +0000
Message-ID: <587234.c6847894555@nixpkgs.nixlore.dev>
In-Reply-To: <587234@nixpkgs.nixlore.dev>
References: <587234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587234#issuecomment-6847894555
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587234`
Commit: [`0b04f56d0b8a242540b2818502f7339a9a94761d`](https://github.com/NixOS/nixpkgs/commit/0b04f56d0b8a242540b2818502f7339a9a94761d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0b04f56d0b8a242540b2818502f7339a9a94761d..pull/587234/head))
Merge: [`bd4ac8743ee96189819cbd9e6b571d7aacb16ee1`](https://github.com/NixOS/nixpkgs/commit/bd4ac8743ee96189819cbd9e6b571d7aacb16ee1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43391788191/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7i35253b0iz7jhcblqkyd8x8mdsaz4i4-wakatime-cli-2.28.4 \
  /nix/store/aga110bkadclyrarl39p2vfbkc0svza9-fishplugin-wakatime-fish-0.0.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1vnj5m06ygkv59c3hwys4rqhg6krrzyr-wakatime-cli-2.28.4 \
  /nix/store/2q87jszacciimghh4c50i6h4s97yamsj-fishplugin-wakatime-fish-0.0.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s9gs4j5qww14h628cna6ixlzig6llr75-fishplugin-wakatime-fish-0.0.6 \
  /nix/store/z49rz7lvfyybfzjnam2gyp5yq3xzrlks-wakatime-cli-2.28.4
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- wakatime-cli
- fishPlugins.wakatime-fish

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- wakatime-cli
- fishPlugins.wakatime-fish

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- fishPlugins.wakatime-fish
- wakatime-cli
