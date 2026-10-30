From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kaniko: 1.25.15 -> 1.25.20
Date: Fri, 30 Oct 2026 16:32:27 +0000
Message-ID: <535062.c6527932344@nixpkgs.nixlore.dev>
In-Reply-To: <535062@nixpkgs.nixlore.dev>
References: <535062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535062#issuecomment-6527932344
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 535062`
Commit: [`9abaad71903ca87759ce333b9473dda1b8b57802`](https://github.com/NixOS/nixpkgs/commit/9abaad71903ca87759ce333b9473dda1b8b57802) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9abaad71903ca87759ce333b9473dda1b8b57802..pull/535062/head))
Merge: [`87efae9540edf3fb9c085c5134b75bd8d0d73b81`](https://github.com/NixOS/nixpkgs/commit/87efae9540edf3fb9c085c5134b75bd8d0d73b81)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41090327196/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2ar56064x6a94bw2ibk5b5w2vjv0x16i-kaniko-1.25.19
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dlwlpq9yba015ylisk92b52zlbxwv2bg-kaniko-1.25.19
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kaniko

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kaniko
