From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.libpulse: 0.7 -> 0.7.1
Date: Fri, 30 Oct 2026 15:50:16 +0000
Message-ID: <535116.c6527013373@nixpkgs.nixlore.dev>
In-Reply-To: <535116@nixpkgs.nixlore.dev>
References: <535116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535116#issuecomment-6527013373
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 535116 --eval local`
Commit: [`6837dcd0daab682c91ffec75b782db2d7ff6b845`](https://github.com/NixOS/nixpkgs/commit/6837dcd0daab682c91ffec75b782db2d7ff6b845) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6837dcd0daab682c91ffec75b782db2d7ff6b845..pull/535116/head))
Merge: [`a2efede0274d9d481528e55606e77ec048528883`](https://github.com/NixOS/nixpkgs/commit/a2efede0274d9d481528e55606e77ec048528883)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41082879070/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7mdjayl0awslzb2aiv5w5i548lsjc9x6-python3.13-libpulse-0.7.1-dist \
  /nix/store/rn1y9dlyjcqj1fjlwzvavqalpa7f3yj8-pa-dlna-1.2.1 \
  /nix/store/jc9hbbvl1amkknzl1hdr8sf3m2frprn1-python3.13-libpulse-0.7.1 \
  /nix/store/a1rlk72afnn36lw6ppam66indkvb9hgq-python3.14-libpulse-0.7.1-dist \
  /nix/store/80w9cacz14ps5p729b5w72jm5piamgza-python3.14-libpulse-0.7.1 \
  /nix/store/dh105cb3yymxj3r2wfgr3qkwrnyyzhwj-pa-dlna-1.2.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g4zl2vmqpdnfiawpqkblh5pcmv2l6k7b-python3.13-libpulse-0.7.1 \
  /nix/store/fjxcm834lmw9vlhpax3p0cqxf8fz0sfc-python3.13-libpulse-0.7.1-dist \
  /nix/store/ym0632nw3cg19780d37512q7s276qn0p-pa-dlna-1.2.1 \
  /nix/store/qbjp70ckbii02zchg08q9sj0khvks308-python3.14-libpulse-0.7.1-dist \
  /nix/store/7zbskzrzdp4xb146my9pyh1sky88qn8n-pa-dlna-1.2.1-dist \
  /nix/store/ipbx31alihla2p2agfgi777jgrxhf5j0-python3.14-libpulse-0.7.1
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.libpulse
- python313Packages.libpulse
- pa-dlna

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.libpulse
- python314Packages.libpulse
- pa-dlna
