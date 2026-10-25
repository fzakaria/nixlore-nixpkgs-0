From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] juce: 8.0.12 -> 9.0.7
Date: Sun, 25 Oct 2026 05:18:25 +0000
Message-ID: <524090.c6393841140@nixpkgs.nixlore.dev>
In-Reply-To: <524090@nixpkgs.nixlore.dev>
References: <524090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524090#issuecomment-6393841140
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261025051825.zYCIfonYx1GHVsGRYL10cddorLoyo_hJUB3DxJ9uSZg@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 524090`
Commit: [`1ca3ac58a6938d6890f8169956e00c90fbe5f48d`](https://github.com/NixOS/nixpkgs/commit/1ca3ac58a6938d6890f8169956e00c90fbe5f48d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1ca3ac58a6938d6890f8169956e00c90fbe5f48d..pull/524090/head))
Merge: [`06732de87fe64551481e3777f73b0c54570c0402`](https://github.com/NixOS/nixpkgs/commit/06732de87fe64551481e3777f73b0c54570c0402)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40164012770/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7rmk7rvxfjkxy9hp91h66lxl3f4l0zv8-juce-9.0.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fdb5z0qzl950l6p98ahfgpkmcba60rlm-juce-9.0.4
```
---
### `x86_64-linux`

  :x: 6 packages failed to build:

- jc303
- airwin2rack
- quad-morph-filter
- ysfx
- noise-repellent
- vaporizer2

  :white_check_mark: 1 package built:

- juce

---
### `aarch64-linux`

  :x: 5 packages failed to build:

- jc303
- quad-morph-filter
- ysfx
- vaporizer2
- noise-repellent

  :white_check_mark: 1 package built:

- juce
