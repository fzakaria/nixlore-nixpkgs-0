From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] comigo: 1.3.10 -> 1.4.0
Date: Thu, 26 Nov 2026 04:38:29 +0000
Message-ID: <592756.c7182772835@nixpkgs.nixlore.dev>
In-Reply-To: <592756@nixpkgs.nixlore.dev>
References: <592756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592756#issuecomment-7182772835
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592756`
Commit: [`3042d2791be9fb717e9361ae4ad90adb881b6929`](https://github.com/NixOS/nixpkgs/commit/3042d2791be9fb717e9361ae4ad90adb881b6929) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3042d2791be9fb717e9361ae4ad90adb881b6929..pull/592756/head))
Merge: [`b4d4a1fc5939548f94bd371dcd3f649f9055c092`](https://github.com/NixOS/nixpkgs/commit/b4d4a1fc5939548f94bd371dcd3f649f9055c092)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45754689552/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6l15zn20hynmj29zch5i4z01f12yyr99-comigo-1.4.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f0v8wjjram203r9725036zip0cma634x-comigo-1.4.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h7n0h1yvlypn7h1j820j8g616ry9k53l-comigo-1.4.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- comigo

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- comigo

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- comigo
