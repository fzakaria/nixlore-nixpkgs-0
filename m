From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-fsharp: 0.3.0-unstable-2026-04-16 -> 0.3.12-unstable-2026-09-12
Date: Sat, 26 Sep 2026 12:08:06 +0000
Message-ID: <525391.c5846141910@nixpkgs.nixlore.dev>
In-Reply-To: <525391@nixpkgs.nixlore.dev>
References: <525391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525391#issuecomment-5846141910
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`05be241`](https://github.com/Defelo/nixpkgs-review-gha/commit/05be2410ba6775b612fe733127703ec71b3b3425))

Command: `nixpkgs-review pr 525391`
Commit: [`2a3cd559adbb898d6fa3a32160e59a04ea4f84f3`](https://github.com/NixOS/nixpkgs/commit/2a3cd559adbb898d6fa3a32160e59a04ea4f84f3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2a3cd559adbb898d6fa3a32160e59a04ea4f84f3..pull/525391/head))
Merge: [`2f7713eecbc1c02f6c38f08a6d64ec9250f1c3f5`](https://github.com/NixOS/nixpkgs/commit/2f7713eecbc1c02f6c38f08a6d64ec9250f1c3f5)

Logs: https://github.com/aciceri/nixpkgs-review-gha/actions/runs/36240207576/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/81rabwgiarv0slzxfvxyg1rbkyyrylmp-evil-helix-20250915 \
  /nix/store/6m63qnlh364pnmi1mqx1qjx17rn0brdv-helix-25.07.1 \
  /nix/store/pbb8ph3s5ibp45gjpsx4gcs232133q8b-python3.13-tree-sitter-fsharp-0.3.12+unstable20260912 \
  /nix/store/0ghnnpiyryxzp94gnsg0cmbj064cp6gs-python3.13-tree-sitter-fsharp-0.3.12+unstable20260912-dist \
  /nix/store/liqs001y49hv75w8gzbz54npksrmizfv-steelix-0-unstable-2026-05-21 \
  /nix/store/8166w287fdkfb4ya75h7pms8b5wb6q13-tree-sitter-fsharp-0.3.12-unstable-2026-09-12 \
  /nix/store/r8imsqwd1gflyxkqzryc68ijj2ir29k1-diffsitter-0.8.4 \
  /nix/store/k02mwl87sdb8cg6639rh8szpgygjd1r6-python3.14-tree-sitter-fsharp-0.3.12+unstable20260912 \
  /nix/store/88hps5z9lqsflc806ava6p6bkzasa938-python3.14-tree-sitter-fsharp-0.3.12+unstable20260912-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/yw66y9q72ihjvcy0hj2fmj0im89adchm-python3.13-tree-sitter-fsharp-0.3.12+unstable20260912 \
  /nix/store/kfq0s8cwm36iq69ag93a6rwj4qh6avbh-steelix-0-unstable-2026-05-21 \
  /nix/store/2ylqji8h0bi70wq2hxlz26s0bwdnb24v-diffsitter-0.8.4 \
  /nix/store/0awrispgp0vypydbchsv68mfk6kdvjmf-evil-helix-20250915 \
  /nix/store/7l9izal2vrgq4hfd72841kqr51gh8jxj-helix-25.07.1 \
  /nix/store/m9kg0jq1kqn0halryrw90gm7v22yfc7c-python3.13-tree-sitter-fsharp-0.3.12+unstable20260912-dist \
  /nix/store/nc96w7fxj2vwnnz2mx3q094nrhl6q22g-python3.14-tree-sitter-fsharp-0.3.12+unstable20260912-dist \
  /nix/store/7yh3dgb9zkaj5j1z58mi9yyhnd14p9n3-tree-sitter-fsharp-0.3.12-unstable-2026-09-12 \
  /nix/store/kjir5spc0hx3s2l6mpw4yknhpm493jjs-python3.14-tree-sitter-fsharp-0.3.12+unstable20260912
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/qfa0a7ws55bjfgn2709i01z81i6h1pfk-python3.14-tree-sitter-fsharp-0.3.12+unstable20260912 \
  /nix/store/mczjndmrbzn0csjvdrlqgpg23rx8fgwg-helix-25.07.1 \
  /nix/store/pk9w56p215plz0ppmg7vp6q31q615jig-steelix-0-unstable-2026-05-21 \
  /nix/store/31gjwpzcyljj2nw7q1fjj0c73nxjn33v-evil-helix-20250915 \
  /nix/store/cbz3yadnk89ihjyxkhyr43rzls0kq3sv-python3.13-tree-sitter-fsharp-0.3.12+unstable20260912 \
  /nix/store/cf4y0a0hgirg6wcp5pban63alrsj5m4j-diffsitter-0.8.4 \
  /nix/store/bxrqbda56mr1j8w98ng9z34zh41nlcmj-python3.14-tree-sitter-fsharp-0.3.12+unstable20260912-dist \
  /nix/store/s0sdf7dmf88xw5b47hskrich0z8ci6nr-python3.13-tree-sitter-fsharp-0.3.12+unstable20260912-dist \
  /nix/store/82c7w0bsdlpwq0gpnzxc39ivy54k6bvn-tree-sitter-fsharp-0.3.12-unstable-2026-09-12
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- diffsitter
- evil-helix
- helix
- steelix
- tree-sitter-grammars.tree-sitter-fsharp
- python313Packages.tree-sitter-grammars.tree-sitter-fsharp
- python314Packages.tree-sitter-grammars.tree-sitter-fsharp

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- diffsitter
- evil-helix
- helix
- steelix
- tree-sitter-grammars.tree-sitter-fsharp
- python314Packages.tree-sitter-grammars.tree-sitter-fsharp
- python313Packages.tree-sitter-grammars.tree-sitter-fsharp

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 7 packages built:

- diffsitter
- evil-helix
- helix
- python313Packages.tree-sitter-grammars.tree-sitter-fsharp
- python314Packages.tree-sitter-grammars.tree-sitter-fsharp
- steelix
- tree-sitter-grammars.tree-sitter-fsharp
