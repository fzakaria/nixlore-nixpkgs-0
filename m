From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinstpatch: 1.1.7 -> 1.1.8
Date: Mon, 19 Oct 2026 22:35:52 +0000
Message-ID: <575519.c6278876628@nixpkgs.nixlore.dev>
In-Reply-To: <575519@nixpkgs.nixlore.dev>
References: <575519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575519#issuecomment-6278876628
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 575519`
Commit: [`8bed4f090c8935ab4c954d0c0f8c2640042c83e3`](https://github.com/NixOS/nixpkgs/commit/8bed4f090c8935ab4c954d0c0f8c2640042c83e3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8bed4f090c8935ab4c954d0c0f8c2640042c83e3..pull/575519/head))
Merge: [`c6f7bd0d0afdcd4903ff3c5ea48f3c0d945bc82e`](https://github.com/NixOS/nixpkgs/commit/c6f7bd0d0afdcd4903ff3c5ea48f3c0d945bc82e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39334693766/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9yc6ns1b85vyw3dn7n5gld7vfs3mqxs5-libinstpatch-1.1.8 \
  /nix/store/8s1hxjim14dgnqc1k1w58mlrqd426zp2-muse-sequencer-4.2.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zl49lwxylsd957plfkm2dr9d215396n9-muse-sequencer-4.2.1 \
  /nix/store/i1v8xlgmh9c8y9jvzzqmlhx3jlkdx82k-libinstpatch-1.1.8
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ny2j0l6wgk8krmwsyzky4fx8wl59w01i-libinstpatch-1.1.8
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- libinstpatch
- muse

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- libinstpatch
- muse

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- libinstpatch
