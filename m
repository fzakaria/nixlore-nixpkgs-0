From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickemu: 4.9.9 -> 4.9.10
Date: Mon, 30 Nov 2026 09:28:17 +0000
Message-ID: <595378.c7274251927@nixpkgs.nixlore.dev>
In-Reply-To: <595378@nixpkgs.nixlore.dev>
References: <595378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595378#issuecomment-7274251927
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595378`
Commit: [`f207b1c188c1dec7e7197ed8c1153f7f10232e7d`](https://github.com/NixOS/nixpkgs/commit/f207b1c188c1dec7e7197ed8c1153f7f10232e7d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f207b1c188c1dec7e7197ed8c1153f7f10232e7d..pull/595378/head))
Merge: [`8deefebdec6b4066b885892cd4146b4c62f79865`](https://github.com/NixOS/nixpkgs/commit/8deefebdec6b4066b885892cd4146b4c62f79865)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46389768712/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pfirilbj873hqj9fzrdxn65fbkx5isqv-quickemu-4.9.10 \
  /nix/store/b4jkwfdxb067r9w2jliyvpfjbfbf1nh5-quickgui-1.2.10-pubcache \
  /nix/store/hsjalysf2swjzx5y373hsw4jnm79bagy-quickgui-1.2.10 \
  /nix/store/crdxxglw549ic1d5vzbsd0j4ypv0ric1-quickgui-1.2.10-debug
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6x7s7a60p2q5yg9z5wzy9lnbhvrn3w91-quickemu-4.9.10
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a5603yf4a6ygnv2k2xf92bf58ri5as2y-quickemu-4.9.10
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- quickemu
- quickgui

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- quickemu

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- quickemu
