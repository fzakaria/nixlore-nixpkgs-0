From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hoppscotch: 26.9.0-0 -> 26.11.1-0
Date: Wed, 11 Nov 2026 13:11:18 +0000
Message-ID: <585593.c6796732110@nixpkgs.nixlore.dev>
In-Reply-To: <585593@nixpkgs.nixlore.dev>
References: <585593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585593#issuecomment-6796732110
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 585593`
Commit: [`fd23b02471e86d86367f0ef1b85f70c628f2cd1f`](https://github.com/NixOS/nixpkgs/commit/fd23b02471e86d86367f0ef1b85f70c628f2cd1f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fd23b02471e86d86367f0ef1b85f70c628f2cd1f..pull/585593/head))
Merge: [`ffe297daddadccc7df9acb1fe1e69b08394ee165`](https://github.com/NixOS/nixpkgs/commit/ffe297daddadccc7df9acb1fe1e69b08394ee165)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43025244712/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kkr003b29yj0alqfr6wdx87cg1drbkqq-hoppscotch-26.10.1-0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l5aj6zlblg85skz6nkpxn68dmc4gmgcr-hoppscotch-26.10.1-0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hoppscotch

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- hoppscotch
