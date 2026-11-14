From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swayfx-unwrapped: 0.6 -> 0.6.1
Date: Sat, 14 Nov 2026 22:38:49 +0000
Message-ID: <588196.c6885311023@nixpkgs.nixlore.dev>
In-Reply-To: <588196@nixpkgs.nixlore.dev>
References: <588196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588196#issuecomment-6885311023
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588196`
Commit: [`ebdf4b0a7afcfe64c4eebed27d400bdef137634e`](https://github.com/NixOS/nixpkgs/commit/ebdf4b0a7afcfe64c4eebed27d400bdef137634e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ebdf4b0a7afcfe64c4eebed27d400bdef137634e..pull/588196/head))
Merge: [`fad95e2e047620c02237d3899ad380241aaff904`](https://github.com/NixOS/nixpkgs/commit/fad95e2e047620c02237d3899ad380241aaff904)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43648936098/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wnxcls5y3ngzkhqny0m9l2j4ricgmqax-swayfx-0.6.1 \
  /nix/store/3dvh6pp0r5rl3byrcaam6l0qriv0yby1-swayfx-unwrapped-0.6.1-debug \
  /nix/store/jy9k83zkasg911wczhb27wpjyjvhwvb7-swayfx-unwrapped-0.6.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vlikw0cq6hy2yjgfmm16vfk8jwi4879w-swayfx-0.6.1 \
  /nix/store/45hpqpg9sgadnw7lwiviq7hb63i9nqrb-swayfx-unwrapped-0.6.1 \
  /nix/store/m1gps1hakg0zfskp487901ry83n898zi-swayfx-unwrapped-0.6.1-debug
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- swayfx-unwrapped
- swayfx

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- swayfx-unwrapped
- swayfx
