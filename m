From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.dolphin: 0-unstable-2026-11-11 -> 0-unstable-2026-11-25
Date: Sat, 28 Nov 2026 03:39:54 +0000
Message-ID: <594372.c7233260987@nixpkgs.nixlore.dev>
In-Reply-To: <594372@nixpkgs.nixlore.dev>
References: <594372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594372#issuecomment-7233260987
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594372`
Commit: [`e644c1995b09bb000c3890491b8cf8482546d27d`](https://github.com/NixOS/nixpkgs/commit/e644c1995b09bb000c3890491b8cf8482546d27d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e644c1995b09bb000c3890491b8cf8482546d27d..pull/594372/head))
Merge: [`580a0e251daaf934cfb6418f1872608f9830d75c`](https://github.com/NixOS/nixpkgs/commit/580a0e251daaf934cfb6418f1872608f9830d75c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46099529477/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ip2axpqb8xcdhbckwmgr1fr9z4sjvyz4-libretro-dolphin-0-unstable-2026-11-25 \
  /nix/store/iz9hc30gpj82rnhwlazmgiik8i391s1z-retroarch-with-cores-1.22.2 \
  /nix/store/9hsi94b64i87dghpwimci5mnbfnhxk0b-retroarch-with-cores-1.22.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yscdhhrl04f5vjx6bvj4dc7639yf0hfh-libretro-dolphin-0-unstable-2026-11-25 \
  /nix/store/jbvbf84a18d12xk13j6qdiw8yv8cn5r1-retroarch-with-cores-1.22.2 \
  /nix/store/809n8ybanw30n2mkj16cja6pgvabjxiw-retroarch-with-cores-1.22.2
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- libretro.dolphin
- retroarch-free
- retroarch-full

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- libretro.dolphin
- retroarch-full
- retroarch-free
