From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluffychat-web: 2.11.1 -> 2.11.3
Date: Tue, 03 Nov 2026 05:40:30 +0000
Message-ID: <581222.c6596380833@nixpkgs.nixlore.dev>
In-Reply-To: <581222@nixpkgs.nixlore.dev>
References: <581222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581222#issuecomment-6596380833
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581222`
Commit: [`7e16ac946b176ac2fb9b894e7cf092f6eeb5d3cd`](https://github.com/NixOS/nixpkgs/commit/7e16ac946b176ac2fb9b894e7cf092f6eeb5d3cd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7e16ac946b176ac2fb9b894e7cf092f6eeb5d3cd..pull/581222/head))
Merge: [`1f441d43f4b588a16ed3a538b7172b0da4350b95`](https://github.com/NixOS/nixpkgs/commit/1f441d43f4b588a16ed3a538b7172b0da4350b95)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41584487354/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x3r7qj3mw7sndq5r8wfd49k8mzh4nqvh-fluffychat-web-2.11.3-pubcache \
  /nix/store/8mx7x4vdllm5kh3z73kvvmnb296x0qh5-fluffychat-linux-2.11.3-debug \
  /nix/store/kigpi2w5yp30k6yf2c3hzqgmxk1cic49-fluffychat-linux-2.11.3 \
  /nix/store/4i31nzrwbsas020r3khy13hfjz57wl2a-fluffychat-web-2.11.3 \
  /nix/store/08yni32xmbhwlfcqiahni5wdy9bb63d4-fluffychat-linux-2.11.3-pubcache
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zr4dacppdici8l35q7b956jgxr1yrzql-fluffychat-linux-2.11.3-pubcache \
  /nix/store/x71kim679sjryllxla3f4nyr7fqzl9b9-fluffychat-web-2.11.3 \
  /nix/store/db8vmkhdwd7dfrqcgdhb098cd7m5ip5x-fluffychat-linux-2.11.3 \
  /nix/store/69q34w1d0811k13w2rdxz4xsxshbwys9-fluffychat-linux-2.11.3-debug \
  /nix/store/gkhz22rlyrlz09966c5574aixi46yf4q-fluffychat-web-2.11.3-pubcache
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- fluffychat
- fluffychat-web

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- fluffychat
- fluffychat-web
