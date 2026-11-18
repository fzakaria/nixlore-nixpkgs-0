From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mackerel-agent: 0.87.2 -> 0.87.3
Date: Wed, 18 Nov 2026 20:58:06 +0000
Message-ID: <589757.c6991441547@nixpkgs.nixlore.dev>
In-Reply-To: <589757@nixpkgs.nixlore.dev>
References: <589757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589757#issuecomment-6991441547
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589757`
Commit: [`4d86fccea253788db0472d2b5486f0f2741421c4`](https://github.com/NixOS/nixpkgs/commit/4d86fccea253788db0472d2b5486f0f2741421c4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4d86fccea253788db0472d2b5486f0f2741421c4..pull/589757/head))
Merge: [`b4bc8800fe01cfe2cc62d8b69682f3342def81d4`](https://github.com/NixOS/nixpkgs/commit/b4bc8800fe01cfe2cc62d8b69682f3342def81d4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44395546583/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hymg4bd09n2ngjfcc3s8wnxg2l1h0fqj-mackerel-agent-0.87.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s461jk1i8jid0fm7p1rdv844a9gxxzf4-mackerel-agent-0.87.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mackerel-agent

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mackerel-agent

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- mackerel-agent
