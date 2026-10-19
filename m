From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makejinja: 2.8.2 -> 2.9.1
Date: Mon, 19 Oct 2026 10:06:01 +0000
Message-ID: <575822.c6264716993@nixpkgs.nixlore.dev>
In-Reply-To: <575822@nixpkgs.nixlore.dev>
References: <575822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575822#issuecomment-6264716993
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575822`
Commit: [`4d85057f1e04cb88c67f0ded48e5374f0f239956`](https://github.com/NixOS/nixpkgs/commit/4d85057f1e04cb88c67f0ded48e5374f0f239956) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4d85057f1e04cb88c67f0ded48e5374f0f239956..pull/575822/head))
Merge: [`1d790af12c0808eeef048d115521c08ec69d21c9`](https://github.com/NixOS/nixpkgs/commit/1d790af12c0808eeef048d115521c08ec69d21c9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39234403986/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hn1hri54xvms5p36mfvz8izaw6nqpyq3-makejinja-2.9.1-dist \
  /nix/store/ak7bikyy0prxzmp86ydh5kxa0x2yq80b-makejinja-2.9.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yhx1504784yv5ng9ii2s9ix2c1icq169-makejinja-2.9.1 \
  /nix/store/b0il181fih5098myfrx7g2zy3cd3xmdg-makejinja-2.9.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0ba07aa5a0zn827mwkl7002psy8v78c3-makejinja-2.9.1 \
  /nix/store/gfzklppzqdh8dvr19nxiy69pmqh31xrm-makejinja-2.9.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- makejinja

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- makejinja

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- makejinja
