From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update treesitter org and org-nvim grammars to maintained fork
Date: Wed, 01 Jul 2026 13:18:32 +0000
Message-ID: <530059.c4855353717@nixpkgs.nixlore.dev>
In-Reply-To: <530059@nixpkgs.nixlore.dev>
References: <530059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530059#issuecomment-4855353717
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`da739d6`](https://github.com/Defelo/nixpkgs-review-gha/commit/da739d6f8aa042c58076aabe30a01639b6ded021))

Command: `nixpkgs-review pr 530059`
Commit: [`d64ac8a6428534095354814aa88c446bfcd80cb6`](https://github.com/NixOS/nixpkgs/commit/d64ac8a6428534095354814aa88c446bfcd80cb6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d64ac8a6428534095354814aa88c446bfcd80cb6..pull/530059/head))
Merge: [`edd2340697b41ea71ce4f5ea4d8187e5d11540ee`](https://github.com/NixOS/nixpkgs/commit/edd2340697b41ea71ce4f5ea4d8187e5d11540ee)

Logs: https://github.com/aciceri/nixpkgs-review-gha/actions/runs/28519549270/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/ww11w3cm6m3yb3815947iq86vwpjlfrm-python3.14-python-tree-sitter-org-nvim-2.0.4 \
  /nix/store/y1amfwz93jx66rf69k57wb4bc4iya8s2-python3.13-python-tree-sitter-org-nvim-2.0.4 \
  /nix/store/dn138g1s642z2rrdihjygxgdyfk9xgnz-tree-sitter-org-nvim-2.0.4 \
  /nix/store/y4wxc9nzl1jkvsyd3ic287yvp30agwqv-python3.13-python-tree-sitter-org-2.0.4 \
  /nix/store/i0hjhcbr3majqkpj9pqmz35nkz5w427x-tree-sitter-org-2.0.4 \
  /nix/store/mjnhicg8zn6plhnr5c7lllhrn798fyf4-diffsitter-0.8.4 \
  /nix/store/s3n4p1bsivrn16iq2agrl4nr0fcphhz6-steelix-0-unstable-2026-05-21 \
  /nix/store/v4k68cadj88abnarl0np377ykq4llymq-evil-helix-20250915 \
  /nix/store/idb4xqa1s57m9xhcy8b281z8iv7vxzz9-python3.14-python-tree-sitter-org-2.0.4-dist \
  /nix/store/ycv3qkxbhn5hpb8pggrbmigwrdqyysmx-helix-25.07.1 \
  /nix/store/sa19dkdq6sr40sd83yf3fvg63hhkk57z-python3.13-python-tree-sitter-org-2.0.4-dist \
  /nix/store/n1nr2a8hv4m05n0pc86x8vf8492qrshv-python3.14-python-tree-sitter-org-2.0.4 \
  /nix/store/maf2b80i54svm3yxk2gkw1p3bhiiyjbr-python3.13-python-tree-sitter-org-nvim-2.0.4-dist \
  /nix/store/q9n715ih8q0fh3kbsp2knjk6472ml77z-python3.14-python-tree-sitter-org-nvim-2.0.4-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/5i8phg33wdll7ip9kdczj22i6hk0n5ad-python3.14-python-tree-sitter-org-2.0.4-dist \
  /nix/store/ixj0ll6kzsjwgmdfiy6aw8qx5zq9wz44-python3.14-python-tree-sitter-org-nvim-2.0.4-dist \
  /nix/store/kfzb4471x84lzpzgr18a7pinn2x95xwv-evil-helix-20250915 \
  /nix/store/zdqcyb6mzhv3drzqwgd5w0zvqjx3xg0h-python3.13-python-tree-sitter-org-nvim-2.0.4 \
  /nix/store/rcypkink94y7sczxghzh3amf6zwz03rw-tree-sitter-org-nvim-2.0.4 \
  /nix/store/hvwin7fc13i7085x9ywx8s951nlrs9x2-python3.13-python-tree-sitter-org-2.0.4-dist \
  /nix/store/9dbz4512kw0lfyk7pzfvg45aa8mx95p0-python3.13-python-tree-sitter-org-2.0.4 \
  /nix/store/g6zsj3462nmx8mpq8dwaqkiyx3z841n5-diffsitter-0.8.4 \
  /nix/store/wxkcq3nnlsyhna7gpnrb7kvnahincm3i-python3.14-python-tree-sitter-org-2.0.4 \
  /nix/store/cy6a24fzfn3mlxzmjc4v7sb3dzdr668v-helix-25.07.1 \
  /nix/store/0377rw1pwlr1y8vbhik61d8gpf3bgnac-python3.13-python-tree-sitter-org-nvim-2.0.4-dist \
  /nix/store/j87xid01vaannydgkykbc7qj81kb2yp8-steelix-0-unstable-2026-05-21 \
  /nix/store/m454rl8zhsh13dnwa29f34a4y91c5740-python3.14-python-tree-sitter-org-nvim-2.0.4 \
  /nix/store/9cx78c9lbxmfcmyf1f310nn8i7ngjr4f-tree-sitter-org-2.0.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/3hcmvd7k33mbx4jywdf43jbab1cszs9b-helix-25.07.1 \
  /nix/store/08jagyyizi6g38pf2bg9pd3433bbfcs2-python3.13-python-tree-sitter-org-nvim-2.0.4 \
  /nix/store/7g27krb4lhnmj9fihwkrhyfn6ds9vbpy-steelix-0-unstable-2026-05-21 \
  /nix/store/0dcwyv7mymli932yqgf78qq3fwn7pxa2-evil-helix-20250915 \
  /nix/store/ip5w06hiba0x20fxy8jr254mcimggs6n-python3.13-python-tree-sitter-org-2.0.4-dist \
  /nix/store/zhvis6fz0v3izsf0fi1ydcabmgfsqwdk-python3.14-python-tree-sitter-org-2.0.4-dist \
  /nix/store/6nk26rajzmqk002c00kj174i4bmfz09v-diffsitter-0.8.4 \
  /nix/store/wzn7lmkm3k7zmf4g9cy3xlpmgnwr5ykc-python3.14-python-tree-sitter-org-2.0.4 \
  /nix/store/98g0nmaqgjdq753c00i2mhl30wn8c7di-python3.14-python-tree-sitter-org-nvim-2.0.4-dist \
  /nix/store/17bzcp07n2s19g3vd11jwhx74as7s7mb-python3.14-python-tree-sitter-org-nvim-2.0.4 \
  /nix/store/psfzvzms7mx57whr61f9dyyqwzmcbm1c-tree-sitter-org-2.0.4 \
  /nix/store/cs4ai1r55ziyvik8b42yncxl0k03qj1a-python3.13-python-tree-sitter-org-2.0.4 \
  /nix/store/vp4hylgwhx9sqb5s15ac2j302cldzz2w-tree-sitter-org-nvim-2.0.4 \
  /nix/store/mh5ia3n9ki7p46wvnnwyjfg3h9y7861x-python3.13-python-tree-sitter-org-nvim-2.0.4-dist
```
---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- diffsitter
- evil-helix
- helix
- python313Packages.tree-sitter-grammars.tree-sitter-org
- python313Packages.tree-sitter-grammars.tree-sitter-org-nvim
- python314Packages.tree-sitter-grammars.tree-sitter-org
- python314Packages.tree-sitter-grammars.tree-sitter-org-nvim
- steelix
- tree-sitter-grammars.tree-sitter-org
- tree-sitter-grammars.tree-sitter-org-nvim

---
### `aarch64-linux`

  :white_check_mark: 10 packages built:

- diffsitter
- evil-helix
- helix
- python313Packages.tree-sitter-grammars.tree-sitter-org
- python313Packages.tree-sitter-grammars.tree-sitter-org-nvim
- python314Packages.tree-sitter-grammars.tree-sitter-org
- python314Packages.tree-sitter-grammars.tree-sitter-org-nvim
- steelix
- tree-sitter-grammars.tree-sitter-org
- tree-sitter-grammars.tree-sitter-org-nvim

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 10 packages built:

- diffsitter
- evil-helix
- helix
- python313Packages.tree-sitter-grammars.tree-sitter-org
- python313Packages.tree-sitter-grammars.tree-sitter-org-nvim
- python314Packages.tree-sitter-grammars.tree-sitter-org
- python314Packages.tree-sitter-grammars.tree-sitter-org-nvim
- steelix
- tree-sitter-grammars.tree-sitter-org
- tree-sitter-grammars.tree-sitter-org-nvim
