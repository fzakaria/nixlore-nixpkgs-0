From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudflared: 2026.10.1 -> 2026.10.3
Date: Fri, 23 Oct 2026 22:28:43 +0000
Message-ID: <576762.c6375997125@nixpkgs.nixlore.dev>
In-Reply-To: <576762@nixpkgs.nixlore.dev>
References: <576762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576762#issuecomment-6375997125
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 576762`
Commit: [`6ed958b166ece07c2ef51894610b876cbcda6a93`](https://github.com/NixOS/nixpkgs/commit/6ed958b166ece07c2ef51894610b876cbcda6a93) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6ed958b166ece07c2ef51894610b876cbcda6a93..pull/576762/head))
Merge: [`4583617ac468e83c743f3f35574b305a2f28dc5f`](https://github.com/NixOS/nixpkgs/commit/4583617ac468e83c743f3f35574b305a2f28dc5f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40033222547/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lad40i6nc48r2d5vdlbzzrzwawsw5i8n-cloudflared-2026.10.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bgz4l7czii32cnzc0kgmk904i5xqx7bl-cloudflared-2026.10.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jiqjra1cq6zqwqp4slcfhk8gfapf7j69-cloudflared-2026.10.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cloudflared

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cloudflared

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cloudflared
