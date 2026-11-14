From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rspamd: 4.2.3 -> 4.3.0
Date: Sat, 14 Nov 2026 07:38:58 +0000
Message-ID: <587866.c6873948713@nixpkgs.nixlore.dev>
In-Reply-To: <587866@nixpkgs.nixlore.dev>
References: <587866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587866#issuecomment-6873948713
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587866`
Commit: [`7e5fb2a6477d1cdd626ce296fb200e38de9e92ff`](https://github.com/NixOS/nixpkgs/commit/7e5fb2a6477d1cdd626ce296fb200e38de9e92ff) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7e5fb2a6477d1cdd626ce296fb200e38de9e92ff..pull/587866/head))
Merge: [`7fe057503d7b00b5a943a92ecf543ce6e6a54948`](https://github.com/NixOS/nixpkgs/commit/7fe057503d7b00b5a943a92ecf543ce6e6a54948)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43571519156/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z342ar7p7arbk5bydqfmfrfsiyikr7pr-rspamd-trainer-unstable-2023-11-27 \
  /nix/store/gvij47p40l6alrdsg8z0ws9q993zpfsf-rspamd-4.3.0 \
  /nix/store/afy58a0sxj1703aypa3dg4g9qb1cf02k-rspamd-trainer-unstable-2023-11-27-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d05gyacfsrl503hbjk8zsm94fj4pv3da-rspamd-trainer-unstable-2023-11-27 \
  /nix/store/xbvl5rrnshmf0ha0zsargmcd6gnj76qj-rspamd-4.3.0 \
  /nix/store/8iim8cawknzqxjgin2zk94vg96jc6lnc-rspamd-trainer-unstable-2023-11-27-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- rspamd
- rspamd-trainer

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- rspamd
- rspamd-trainer
