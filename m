From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkcut: 2.1.7 -> 2.1.8
Date: Sat, 31 Oct 2026 00:11:23 +0000
Message-ID: <535816.c6536286618@nixpkgs.nixlore.dev>
In-Reply-To: <535816@nixpkgs.nixlore.dev>
References: <535816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535816#issuecomment-6536286618
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 535816 --eval local`
Commit: [`0b23b68f6b17c77d1f45898a4266403c7cdc933b`](https://github.com/NixOS/nixpkgs/commit/0b23b68f6b17c77d1f45898a4266403c7cdc933b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0b23b68f6b17c77d1f45898a4266403c7cdc933b..pull/535816/head))
Merge: [`8b70a50e8f31e6c99876967ccc4bd0c272bbb32b`](https://github.com/NixOS/nixpkgs/commit/8b70a50e8f31e6c99876967ccc4bd0c272bbb32b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41144158039/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4xz4s1d5jkxvb9g7d3l5qypd1nvqixn1-inkcut-2.1.8 \
  /nix/store/jh4dbhzxr81dp7ii1rswnnlj2lh0r4hr-inkcut-inkscape-plugin \
  /nix/store/0zcc20jn660w7q27yc30l0f76x2br9h9-inkcut-2.1.8-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k23aa79cybqg1cxqiw09s4ajlm16l3jn-inkcut-inkscape-plugin \
  /nix/store/493aj51x047q01152dr71lmakcwn9is8-inkcut-2.1.8-dist \
  /nix/store/axbiqr8s7abkpj02ibnv8n291wjcna8b-inkcut-2.1.8
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- inkcut
- inkscape-extensions.inkcut

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- inkcut
- inkscape-extensions.inkcut

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- inkcut
- inkscape-extensions.inkcut
