From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.qutip: 5.2.3.post1 -> 5.3.1
Date: Sun, 25 Oct 2026 04:56:24 +0000
Message-ID: <526927.c6393660432@nixpkgs.nixlore.dev>
In-Reply-To: <526927@nixpkgs.nixlore.dev>
References: <526927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526927#issuecomment-6393660432
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 526927`
Commit: [`e0a50236f010ec68d833130cddc936b37d7a3722`](https://github.com/NixOS/nixpkgs/commit/e0a50236f010ec68d833130cddc936b37d7a3722) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e0a50236f010ec68d833130cddc936b37d7a3722..pull/526927/head))
Merge: [`e41a2b5838559bb2673b0862a59d661b0b1e6a91`](https://github.com/NixOS/nixpkgs/commit/e41a2b5838559bb2673b0862a59d661b0b1e6a91)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40163551426/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r18s1w14xgvzr1spaf39msmzbk9nvi8s-python3.14-qutip-5.3.1-dist \
  /nix/store/3hwzzn5g2azgwqxx3jjjpszv96ivm7fz-python3.13-qutip-5.3.1 \
  /nix/store/jhw0z03i5fb9wff8c5cgry7dbvvcyfnx-python3.13-qutip-5.3.1-dist \
  /nix/store/4vjwr39r1x0i58q7f7ycr1y8yrdlqchp-python3.14-qutip-5.3.1
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.qutip
- python314Packages.qutip

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
