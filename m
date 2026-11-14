From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwjs: 0.119.2 -> 0.120.0
Date: Sat, 14 Nov 2026 22:44:47 +0000
Message-ID: <588017.c6885380697@nixpkgs.nixlore.dev>
In-Reply-To: <588017@nixpkgs.nixlore.dev>
References: <588017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588017#issuecomment-6885380697
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588017`
Commit: [`42de49e052c79b0de0ff3ca3617e459d58053aed`](https://github.com/NixOS/nixpkgs/commit/42de49e052c79b0de0ff3ca3617e459d58053aed) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/42de49e052c79b0de0ff3ca3617e459d58053aed..pull/588017/head))
Merge: [`1bb06a730d31f1e14b7967648aefe202cced89af`](https://github.com/NixOS/nixpkgs/commit/1bb06a730d31f1e14b7967648aefe202cced89af)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43649429414/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qlb33ghpz2in8v3vv2lkb4dm7p7qn2w9-nwjs-0.120.0 \
  /nix/store/jv6zihv4qcsb1fwbzjpvqyh97ympm6m0-gridtracker-1.24.0922 \
  /nix/store/7pihr8fifrbrkfcz8qsbdfpaq9xhq007-onlykey-5.5.0 \
  /nix/store/qic3wxn88ip52bhdvgg8i1vvxv5iabdc-piskel-0.15.2-SNAPSHOT-unstable-2026-04-09 \
  /nix/store/llfwxi58n2s4h3y8pay1l9hgb7wagdml-betaflight-configurator-10.10.0 \
  /nix/store/b8khkbdw96hapic1q9y0fa5pdlxg7f6w-pinegrow-7.8 \
  /nix/store/wr96z5yan48q9rlsjhfa17z1975nzrxy-icestudio-1.0.0.PRw-20260821-unstable-2026-08-20 \
  /nix/store/isqid8hrmzv0gdgnahdrsa2whwdc0n0d-nwjs-0.120.0 \
  /nix/store/hd96qzhybmk8c7qypyx9cibpazgraq1r-pinegrow-6.8 \
  /nix/store/6fpnj0gbqkgvpmmlafyy8n7xwi9cjdyw-emuflight-configurator-0.4.3 \
  /nix/store/6scx15j5fk5g52fyjh5favdppcd131ak-deezer-enhanced-1.5.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m2yjl6smqzfhnk974klhxrikilwpqghw-onlykey-5.5.0 \
  /nix/store/jz434yc5wc7lsbvdx4m46bnxfqhh4x3q-nwjs-0.120.0 \
  /nix/store/p3cd49a8cw80993z6iym6ap0i46h656g-emuflight-configurator-0.4.3 \
  /nix/store/7lyq0qv8yjsr6z2z6vqz31i0q4azajgf-icestudio-1.0.0.PRw-20260821-unstable-2026-08-20 \
  /nix/store/nwmqrh53d0iwx4ij7gjiplslr3gynlry-piskel-0.15.2-SNAPSHOT-unstable-2026-04-09 \
  /nix/store/49glqg2gjx8ckqzpah1n2swjka80xjj2-gridtracker-1.24.0922 \
  /nix/store/2wp09zvlccwsggal5ipkwrw3wf5bk5js-betaflight-configurator-10.10.0 \
  /nix/store/wjrl768q19338apajnmdfb053zzizf5x-nwjs-0.120.0
```
---
### `x86_64-linux`

  :white_check_mark: 11 packages built:

- deezer-enhanced
- gridtracker
- emuflight-configurator
- nwjs
- nwjs-sdk
- onlykey
- pinegrow
- pinegrow6
- icestudio
- betaflight-configurator
- piskel

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- gridtracker
- icestudio
- nwjs
- nwjs-sdk
- onlykey
- piskel
- emuflight-configurator
- betaflight-configurator
