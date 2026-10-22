From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gguf: 10798 -> 11707
Date: Thu, 22 Oct 2026 01:13:22 +0000
Message-ID: <567063.c6330256986@nixpkgs.nixlore.dev>
In-Reply-To: <567063@nixpkgs.nixlore.dev>
References: <567063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567063#issuecomment-6330256986
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 567063`
Commit: [`947d2d64da6ff7263cc4b40c4e49fb245189758e`](https://github.com/NixOS/nixpkgs/commit/947d2d64da6ff7263cc4b40c4e49fb245189758e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/947d2d64da6ff7263cc4b40c4e49fb245189758e..pull/567063/head))
Merge: [`5554be3d5afec8c02d18fa8b13ae40f7f3b904c1`](https://github.com/NixOS/nixpkgs/commit/5554be3d5afec8c02d18fa8b13ae40f7f3b904c1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39695256247/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vvrbv7yyakhy8wmx9ccx17rk7hhjssng-python3.14-gguf-11707 \
  /nix/store/pmaispyg6c723g992v9qpk2f1wgxgnj3-python3.13-tinygrad-0.14.0 \
  /nix/store/qz498114s702hvdps4fq52li0b0ysl5p-python3.13-gguf-11707-dist \
  /nix/store/3ciamjl48cpy5bfpp2djiqww5gb88mpv-python3.13-tinygrad-0.14.0-dist \
  /nix/store/j972pb1rrbf34c9c2dj3skw2b6f5pg0y-python3.14-gguf-11707-dist \
  /nix/store/jmn2f02vn7sw1lvgb98k0h256zcy8yaj-python3.13-gguf-11707
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/86vggypxaglg9rckd83qkancliccbhrb-python3.13-gguf-11707-dist \
  /nix/store/jniysdisf2ljxlrp188wyjvymnxq4sfm-python3.13-gguf-11707 \
  /nix/store/n7vk33gk62jpfdgyk0micwxwx316xjk7-python3.14-gguf-11707 \
  /nix/store/idsif0dan2vzy4r33mnxj7y2yxcixp02-python3.14-gguf-11707-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nbzhgy7cjp9945b7jvjg0wfq08xx0b7g-python3.14-gguf-11707 \
  /nix/store/v6146ka3wdj4f8xcjbiqbpwbi90c1jki-python3.13-gguf-11707 \
  /nix/store/hj4rfp7l8q54m75pnkd6aa44pxxszdh9-python3.13-gguf-11707-dist \
  /nix/store/2j3n9d0vz5kib8q4k0slv27j70jc9id8-python3.14-gguf-11707-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- python314Packages.tinygrad

  :white_check_mark: 3 packages built:

- python313Packages.gguf
- python314Packages.gguf
- python313Packages.tinygrad

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python314Packages.tinygrad
- python313Packages.tinygrad

  :white_check_mark: 2 packages built:

- python314Packages.gguf
- python313Packages.gguf

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.tinygrad
- python314Packages.tinygrad

  :white_check_mark: 2 packages built:

- python313Packages.gguf
- python314Packages.gguf
