From: "MoraxycBot" <MoraxycBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nezha: 2.7.0 -> 2.8.2; nezha-agent: 2.4.0 -> 2.5.0; nezha-theme-admin: 2.6.1 -> 2.7.1
Date: Sat, 28 Nov 2026 15:21:18 +0000
Message-ID: <594464.c7241402534@nixpkgs.nixlore.dev>
In-Reply-To: <594464@nixpkgs.nixlore.dev>
References: <594464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594464#issuecomment-7241402534
X-GitHub-Login: MoraxycBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 594464`
Commit: [`b59d056501653a045f10270dc48d704ba8360b3d`](https://github.com/NixOS/nixpkgs/commit/b59d056501653a045f10270dc48d704ba8360b3d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b59d056501653a045f10270dc48d704ba8360b3d..pull/594464/head))
Merge: [`513ffe7a326f51fe1da2d1613df4a9294594f49f`](https://github.com/NixOS/nixpkgs/commit/513ffe7a326f51fe1da2d1613df4a9294594f49f)

Logs: https://github.com/Moraxyc/nixpkgs-review-gha/actions/runs/46158017573/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/yfrn74p6m77b9n9y9dkngv2dn7scli44-nezha-2.8.2 \
  /nix/store/sr04ma1mrlvpjs94z4ggw6dwrvx89z3v-nezha-theme-admin-2.7.1 \
  /nix/store/af1qrp26d64mxw8grq28aaj78jwp72hk-nezha-agent-2.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/bz65nm4ip49v4cc4lwbnzyy2rx8gdhl2-nezha-2.8.2 \
  /nix/store/82q3v3rw6kqkcywx66267fik2jxnjrnn-nezha-theme-admin-2.7.1 \
  /nix/store/bas8z81y8ccxqk6lhz0ryas4m3i8gdpz-nezha-agent-2.5.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/c6q7qmvmpmhq9wcp3cjhlr58qs301ndv-nezha-2.8.2 \
  /nix/store/hbqgl4g872isjkx73c36ac6ik5c91kxl-nezha-agent-2.5.0 \
  /nix/store/j322fjli60pzrxzjwy73af390jrqhwjw-nezha-theme-admin-2.7.1
```
---
### `x86_64-linux`
:white_check_mark: 3 packages built:

- nezha-agent
- nezha-theme-admin
- nezha

---
### `aarch64-linux`
:white_check_mark: 3 packages built:

- nezha-agent
- nezha-theme-admin
- nezha

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 3 packages built:

- nezha
- nezha-agent
- nezha-theme-admin
