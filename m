From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jujutsu: 0.35.0 -> 0.36.0
Date: Thu, 04 Dec 2025 08:19:04 +0000
Message-ID: <467754.c3610819748@nixpkgs.nixlore.dev>
In-Reply-To: <467754@nixpkgs.nixlore.dev>
References: <467754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467754#issuecomment-3610819748
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 467754`
Commit: [`5ecbb15c84a40dfa30583c4d4087c0d086f9041d`](https://github.com/NixOS/nixpkgs/commit/5ecbb15c84a40dfa30583c4d4087c0d086f9041d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5ecbb15c84a40dfa30583c4d4087c0d086f9041d..pull/467754/head))
Merge: [`4e01a4ce22d1ec9e069d53b3629f1aff4d9c089e`](https://github.com/NixOS/nixpkgs/commit/4e01a4ce22d1ec9e069d53b3629f1aff4d9c089e)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/19920976909

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-467754-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/nwxzn2irp8z1wwlpff1hf23d2mqvim63-ctags-lsp-0.9.0 \
  /nix/store/k1901d00hfg49ksp98xyhphafsmh0snw-jj-fzf-0.34.0 \
  /nix/store/41dd7ddr66cszmkgg0id84d8m1mk0d5g-jujutsu-0.36.0 \
  /nix/store/nx3l64ffigbc2i96wplj7kli6f0h88gh-lazyjj-0.6.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-467754-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/mfhm0afbiwkpxxx1rkckl13xqwqkjv6x-ctags-lsp-0.9.0 \
  /nix/store/z4c0pdga4z8z3nam2sdyhi7yjpdlq5iv-jj-fzf-0.34.0 \
  /nix/store/q03vca293p9ww0dx1ccf803fyad3h6sn-jujutsu-0.36.0 \
  /nix/store/x4zfbak10wk9llx34pba4wggzdjcamll-lazyjj-0.6.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-467754-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/y4d8bk4yvkxnq3ng94sxz8alf46jrbbb-ctags-lsp-0.9.0 \
  /nix/store/p4365gj83lqm14hyb27qq0brdgrkcsav-jj-fzf-0.34.0 \
  /nix/store/8jz02gp8dkwpv8v27srn9gqimzjimycq-jujutsu-0.36.0 \
  /nix/store/2bywj9l6vsnv1pvw4zpqmkgj14px0n2m-lazyjj-0.6.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-467754-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/wmblcbyys5w8lvm7ak5j2d4lnk22i4vg-ctags-lsp-0.9.0 \
  /nix/store/l4vsnvv9wqnbi8ypqnr58bdwxq5xwy82-jj-fzf-0.34.0 \
  /nix/store/bxlq79vxr1jkd5lr9q26bm7vp29i8760-jujutsu-0.36.0 \
  /nix/store/00f2vvqwgwm00c2kw8ls0s6rqns08lbc-lazyjj-0.6.1
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- ctags-lsp
- jj-fzf
- jujutsu
- lazyjj

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- ctags-lsp
- jj-fzf
- jujutsu
- lazyjj

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- ctags-lsp
- jj-fzf
- jujutsu
- lazyjj

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- ctags-lsp
- jj-fzf
- jujutsu
- lazyjj
