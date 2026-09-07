From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] typescript_7: remove $out/bin/tsgo
Date: Mon, 07 Sep 2026 22:58:14 +0000
Message-ID: <560917.c5576433824@nixpkgs.nixlore.dev>
In-Reply-To: <560917@nixpkgs.nixlore.dev>
References: <560917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560917#issuecomment-5576433824
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`85fc054`](https://github.com/Defelo/nixpkgs-review-gha/commit/85fc0549658e31285fa30c00900130eb054e9e58))

Command: `nixpkgs-review pr 560917`
Commit: [`0d7d82b7c93e4f89b8cbbcddc799c7af2360457f`](https://github.com/NixOS/nixpkgs/commit/0d7d82b7c93e4f89b8cbbcddc799c7af2360457f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0d7d82b7c93e4f89b8cbbcddc799c7af2360457f..pull/560917/head))
Merge: [`7aa8da670bed3981d07b8a62f9b92cafadd2d571`](https://github.com/NixOS/nixpkgs/commit/7aa8da670bed3981d07b8a62f9b92cafadd2d571)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/34148725579/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/c923csqyr6jz5i2vgzpvyk93fwfy0csm-mcp-server-memory-2026.8.18 \
  /nix/store/bil1khihzkvh19d6v1bpxshsd5dfpv8p-aeson-typescript-0.6.4.0 \
  /nix/store/7nmv8nvzlzgqmb4hlaikjl6frbm07fxq-ironcalc-0.7.1-unstable-2026-04-29 \
  /nix/store/24cw4nw4274vk6imh1ri0gngjyfqz0hl-qui-1.26.0 \
  /nix/store/qw9kpvdly7xzyw5747plh90dvhp4lg1j-element-desktop-1.12.26 \
  /nix/store/957mij1cv8jb4f9kbs3kpbz4a1ihbj5j-aeson-typescript-0.6.4.0-doc \
  /nix/store/mffrv7bz6fqk1ica9iswdcz6i90adqp7-typescript-7.0.2 \
  /nix/store/mhsjm4f6hf6xkq4wk7vsc4y9grki0lf9-convertx-0.18.0 \
  /nix/store/1hi7g3rnlx1rbx0cw0xr4q17xza5hd3q-mediaharbor-2.1.0 \
  /nix/store/2sgfazbncbchs180jvzcqniahr3lykz6-servant-typescript-0.1.0.3-doc \
  /nix/store/g93fhcj8i5nq1s0v07irsv2fhlqk7g7b-servant-typescript-0.1.0.3 \
  /nix/store/igj0g2s8qr6imfb07br93j0p33673cpm-ags-1.8.2 \
  /nix/store/9k3d390six6pjrp5xcxq9fj7n4k6hyal-mcp-server-filesystem-2026.8.18 \
  /nix/store/f51z1lmpz6kaf1b042y2k3dvlbd17ch9-mcp-server-sequential-thinking-2026.8.18 \
  /nix/store/83p2zjm42pb349b484fd1wgbpr4c165g-ignition-2.4.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/26d5fg93wrnr36hni1qzxcv51c77lczk-servant-typescript-0.1.0.3 \
  /nix/store/015y21n9jnpj1rjbw6gsfxd7mvbx4pd4-aeson-typescript-0.6.4.0-doc \
  /nix/store/i1439qg1ffh4gnvl8fcb0fi90bprk37w-qui-1.26.0 \
  /nix/store/ng054kinbpp5criy986ig1i7qc33c5li-typescript-7.0.2 \
  /nix/store/vfsnxsvpj9a2xqizic4w4g0him72vzi4-mcp-server-sequential-thinking-2026.8.18 \
  /nix/store/n3wn9bvb8w3phfys41kwd5l4488zmlmq-servant-typescript-0.1.0.3-doc \
  /nix/store/c0fqzj6491q0b12mwyiifc8ri46ql1ba-mcp-server-memory-2026.8.18 \
  /nix/store/b563br23dsirl7xp9rwqbjf166b6hcd9-ags-1.8.2 \
  /nix/store/bj9j629p7h5yvglbm7sqqp3wq1vf3lpz-ignition-2.4.1 \
  /nix/store/4y1nbwbi1m1ypja2jlchjndpxnrw7b08-element-desktop-1.12.26 \
  /nix/store/bba5fphf92a7qdwjxi737ylr7h2w90x8-aeson-typescript-0.6.4.0 \
  /nix/store/3by1pfvw0knicaz0grcmhwvgjfg3bxzq-mcp-server-filesystem-2026.8.18
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/ik1qj4glr45snjnzpsaxlv6jca8xys1j-aeson-typescript-0.6.4.0 \
  /nix/store/hpdwb55a0jh9qs8gxny5vh3c86yqym8h-mcp-server-filesystem-2026.8.18 \
  /nix/store/ynprir0kbhkdi1pjgg8hgyiqb29gqvvf-typescript-7.0.2 \
  /nix/store/14q2p6f54y7pxvrcclhgwc4lj53dkmdh-qui-1.26.0 \
  /nix/store/0hlm00v98kx7nkl5hbd304gmccbbskks-aeson-typescript-0.6.4.0-doc \
  /nix/store/0f1lranj0z4l104bkw2g5fmb0vd8gckf-servant-typescript-0.1.0.3-doc \
  /nix/store/9qk9lmcqq3gcxjf40l32g2qj0bl96ykh-element-desktop-1.12.26 \
  /nix/store/gnh52pmnf0qzfv4cvq36my2sbh3hpsmn-servant-typescript-0.1.0.3 \
  /nix/store/8ls5vksfhxvlgzp5j3gsi228bj6zsswa-mcp-server-memory-2026.8.18 \
  /nix/store/yad5p43mizmgs02837qmp5cyvrkillhx-mcp-server-sequential-thinking-2026.8.18
```
---
### `x86_64-linux`
:white_check_mark: 13 packages built:

- ags_1
- convertx
- element-desktop
- haskellPackages.aeson-typescript
- haskellPackages.servant-typescript
- ignition
- ironcalc
- mcp-server-filesystem
- mcp-server-memory
- mcp-server-sequential-thinking
- mediaharbor
- qui
- typescript (typescript_7)

---
### `aarch64-linux`
:x: 2 packages failed to build:

- convertx
- mediaharbor
:white_check_mark: 10 packages built:

- ags_1
- element-desktop
- haskellPackages.aeson-typescript
- haskellPackages.servant-typescript
- ignition
- mcp-server-filesystem
- mcp-server-memory
- mcp-server-sequential-thinking
- qui
- typescript (typescript_7)

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 8 packages built:

- element-desktop
- haskellPackages.aeson-typescript
- haskellPackages.servant-typescript
- mcp-server-filesystem
- mcp-server-memory
- mcp-server-sequential-thinking
- qui
- typescript (typescript_7)
