From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] otel-desktop-viewer: 0.7.0 -> 0.9.0
Date: Fri, 30 Oct 2026 07:55:38 +0000
Message-ID: <579947.c6517787307@nixpkgs.nixlore.dev>
In-Reply-To: <579947@nixpkgs.nixlore.dev>
References: <579947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579947#issuecomment-6517787307
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579947`
Commit: [`a977537aa05625d8152c3ee2644c25cf1a05d947`](https://github.com/NixOS/nixpkgs/commit/a977537aa05625d8152c3ee2644c25cf1a05d947) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a977537aa05625d8152c3ee2644c25cf1a05d947..pull/579947/head))
Merge: [`fbdb5d795aa22f795caa45f6074a3d8eeb56e92d`](https://github.com/NixOS/nixpkgs/commit/fbdb5d795aa22f795caa45f6074a3d8eeb56e92d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41021380321/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f7nj0g3bg05v9jfc7h632g2bjsq7jqi6-otel-desktop-viewer-0.6.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/70sjhs2ahlabpyf3k11fqpv28pkw9h0n-otel-desktop-viewer-0.6.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- otel-desktop-viewer

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- otel-desktop-viewer

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- otel-desktop-viewer
