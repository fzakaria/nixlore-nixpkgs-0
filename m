From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetch: 2.50.1 -> 2.50.2
Date: Sat, 16 Aug 2025 15:18:58 +0000
Message-ID: <434251.c3193733182@nixpkgs.nixlore.dev>
In-Reply-To: <434251@nixpkgs.nixlore.dev>
References: <434251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434251#issuecomment-3193733182
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 434251`
Commit: [`ebfb49f0c75e6db499f7469c6ad15ddf7333de25`](https://github.com/NixOS/nixpkgs/commit/ebfb49f0c75e6db499f7469c6ad15ddf7333de25) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ebfb49f0c75e6db499f7469c6ad15ddf7333de25..pull/434251/head))
Merge: [`b0fd817e5db190280a56047f9fa496802cb6965a`](https://github.com/NixOS/nixpkgs/commit/b0fd817e5db190280a56047f9fa496802cb6965a)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17009830194

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-434251-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/8s1y3z1807b2k7zp00nnkc7lkf9c23mg-fastfetch-2.50.2 \
  /nix/store/7vzl0zgc4m2hppgnirnm36ncwx6k548y-fastfetch-2.50.2-man \
  /nix/store/vp0b5pkccs9pfs1dhd410vg2n2iy2dlb-fastfetch-2.50.2 \
  /nix/store/6c7vs4xa2v1wq0mk8wgw452m0k41h4vb-fastfetch-2.50.2-man
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-434251-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/4z4qcjp760m4jfn55nqh63injbcahv55-fastfetch-2.50.2 \
  /nix/store/i087qq66m1dlcw54inrkhpgg71zwzrss-fastfetch-2.50.2-man \
  /nix/store/y5pvg73ppq6m8pr2vwvv7dbszd49m8d7-fastfetch-2.50.2 \
  /nix/store/1z006q41275rcsdmlkcyyxfk2cbn2j9x-fastfetch-2.50.2-man
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-434251-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1i02smgj625wf39v89hjx9gvsrg036hd-fastfetch-2.50.2 \
  /nix/store/2b29xspv9h45c5nghq83jkr85nhcc6dc-fastfetch-2.50.2-man \
  /nix/store/ar84s7z3k5i9w9ysrcd6bvfps1z63130-fastfetch-2.50.2 \
  /nix/store/qg0grr0msh7fsagcwbpmbig66fq615z8-fastfetch-2.50.2-man
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- fastfetch
- fastfetch.man
- fastfetchMinimal
- fastfetchMinimal.man

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- fastfetch
- fastfetch.man
- fastfetchMinimal
- fastfetchMinimal.man

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- fastfetch
- fastfetch.man
- fastfetchMinimal
- fastfetchMinimal.man

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- fastfetch
- fastfetch.man
- fastfetchMinimal
- fastfetchMinimal.man
