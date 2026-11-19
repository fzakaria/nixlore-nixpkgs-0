From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.opentelemetry: 1.4.2 -> 1.5.0
Date: Thu, 19 Nov 2026 00:39:55 +0000
Message-ID: <589856.c6995999941@nixpkgs.nixlore.dev>
In-Reply-To: <589856@nixpkgs.nixlore.dev>
References: <589856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589856#issuecomment-6995999941
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589856`
Commit: [`dadfc6356530c30a229772cbda91978328612f5f`](https://github.com/NixOS/nixpkgs/commit/dadfc6356530c30a229772cbda91978328612f5f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dadfc6356530c30a229772cbda91978328612f5f..pull/589856/head))
Merge: [`552976a529c0009d2d042998da0c68a71621a4d8`](https://github.com/NixOS/nixpkgs/commit/552976a529c0009d2d042998da0c68a71621a4d8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44426688375/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w40sdvbvw03g531yybrizii8ipxryfar-php-opentelemetry-1.5.0 \
  /nix/store/mi0yzbz3qajmhch6dpfa4smajr6r19h5-php-opentelemetry-1.5.0 \
  /nix/store/fdl5y5az01z3mj0gnmdmkxaikq1471v4-php-opentelemetry-1.5.0 \
  /nix/store/6symx5hv8nw1c3fdv3xhr423yiiyryrz-php-opentelemetry-1.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/achzkx3k43mkbwak3pl6fz17qdlj0fab-php-opentelemetry-1.5.0 \
  /nix/store/i4dhrmrqvyjj3b2hs6gxbhhazl3n5lra-php-opentelemetry-1.5.0 \
  /nix/store/616yz8w3cwyfqxwnm12p9bqnl7vgcy5i-php-opentelemetry-1.5.0 \
  /nix/store/pm9y5afc3hj0ndgd0hhgrg7rkbc5zivn-php-opentelemetry-1.5.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qf231pn50il0g98g0jx4x0r9s5bs0g2m-php-opentelemetry-1.5.0 \
  /nix/store/51s96nn1yy9r7b91z6am4y4bsmmgwbsg-php-opentelemetry-1.5.0 \
  /nix/store/b54n9qpw71hw0dafl5kwf11p1jh4m0wr-php-opentelemetry-1.5.0 \
  /nix/store/1ld3cqg9dkr4r7lm7rmgd1sfc3afldfi-php-opentelemetry-1.5.0
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- phpExtensions.opentelemetry (php85Extensions.opentelemetry)
- php86Extensions.opentelemetry
- php83Extensions.opentelemetry
- php84Extensions.opentelemetry

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- php83Extensions.opentelemetry
- php86Extensions.opentelemetry
- phpExtensions.opentelemetry (php85Extensions.opentelemetry)
- php84Extensions.opentelemetry

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- php83Extensions.opentelemetry
- php84Extensions.opentelemetry
- phpExtensions.opentelemetry (php85Extensions.opentelemetry)
- php86Extensions.opentelemetry
