From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmrig-proxy: 6.24.0 -> 6.26.0
Date: Sat, 31 Oct 2026 08:44:16 +0000
Message-ID: <504445.c6541292023@nixpkgs.nixlore.dev>
In-Reply-To: <504445@nixpkgs.nixlore.dev>
References: <504445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504445#issuecomment-6541292023
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 504445 --eval local`
Commit: [`c4c48281519a3a36f1e059c5ae43c209a86e0761`](https://github.com/NixOS/nixpkgs/commit/c4c48281519a3a36f1e059c5ae43c209a86e0761) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c4c48281519a3a36f1e059c5ae43c209a86e0761..pull/504445/head))
Merge: [`aefdd49f52af339b7a6fb65c6000f5235a07b76d`](https://github.com/NixOS/nixpkgs/commit/aefdd49f52af339b7a6fb65c6000f5235a07b76d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41183340240/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g6amkg4d9mg0f3ghdg1j6xrjyslppb86-xmrig-proxy-6.26.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z02nnlp5154z8m8hrcd5f3d9bjrxinxm-xmrig-proxy-6.26.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rvshj2ydynj492cizay79i6c2mdvj7gc-xmrig-proxy-6.26.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- xmrig-proxy

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- xmrig-proxy

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- xmrig-proxy
