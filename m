From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jpylyzer: 2.2.1 -> 2.3.0b2
Date: Sun, 25 Oct 2026 06:19:53 +0000
Message-ID: <568976.c6394321668@nixpkgs.nixlore.dev>
In-Reply-To: <568976@nixpkgs.nixlore.dev>
References: <568976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568976#issuecomment-6394321668
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 568976`
Commit: [`26ee00e79cf072473fb92d17d4794a5d22929d60`](https://github.com/NixOS/nixpkgs/commit/26ee00e79cf072473fb92d17d4794a5d22929d60) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/26ee00e79cf072473fb92d17d4794a5d22929d60..pull/568976/head))
Merge: [`48286c2f8b4d96d9cb8cc2ea56fd9bf9fa0bd066`](https://github.com/NixOS/nixpkgs/commit/48286c2f8b4d96d9cb8cc2ea56fd9bf9fa0bd066)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40167959918/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rv6pf1x5lgp7f1av1g3hx4m6ll30yx84-python3.14-jpylyzer-2.3.0b2-dist \
  /nix/store/avawn0qfd7nb5g0kw99dpp9r001ys73d-python3.14-jpylyzer-2.3.0b2 \
  /nix/store/axlc29bvac16jiq5sxbfhsmip4zagshv-python3.13-jpylyzer-2.3.0b2 \
  /nix/store/3z183h0mca4py9g7pb8vbhbv4vgik8vk-python3.13-jpylyzer-2.3.0b2-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hqkg1498mbkjxby262pzkaxmnnvyqj2q-python3.14-jpylyzer-2.3.0b2-dist \
  /nix/store/ldm31xj33gjd8kal1ncw8zfmjj0bsv9c-python3.13-jpylyzer-2.3.0b2-dist \
  /nix/store/jqcsfhzh77bgj6405r2lkcrm7p02sad6-python3.13-jpylyzer-2.3.0b2 \
  /nix/store/vdqyqn8yndsgzicrn1nbckm1d1ggy1d1-python3.14-jpylyzer-2.3.0b2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2wgmkdp59n5w4ysxhjkj521mm59i6bzd-python3.13-jpylyzer-2.3.0b2 \
  /nix/store/fqwpmkf9x7km967xh4av5wc7gavsd5lx-python3.14-jpylyzer-2.3.0b2 \
  /nix/store/zdmdyjl4j3n5m3kgg5lpilqm8dyvj1js-python3.13-jpylyzer-2.3.0b2-dist \
  /nix/store/xpyrfn3z78dn2p7a5498byhlphdf9x9n-python3.14-jpylyzer-2.3.0b2-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- jpylyzer (python314Packages.jpylyzer)
- python313Packages.jpylyzer

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- jpylyzer (python314Packages.jpylyzer)
- python313Packages.jpylyzer

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- jpylyzer (python314Packages.jpylyzer)
- python313Packages.jpylyzer
