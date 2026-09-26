From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-tcl: 0-unstable-2025-05-14 -> 0-unstable-2026-08-05
Date: Sat, 26 Sep 2026 12:05:38 +0000
Message-ID: <563060.c5846122500@nixpkgs.nixlore.dev>
In-Reply-To: <563060@nixpkgs.nixlore.dev>
References: <563060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563060#issuecomment-5846122500
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`05be241`](https://github.com/Defelo/nixpkgs-review-gha/commit/05be2410ba6775b612fe733127703ec71b3b3425))

Command: `nixpkgs-review pr 563060`
Commit: [`febb643e21cf4cf77ab6f13fdeaaa6c548a24a30`](https://github.com/NixOS/nixpkgs/commit/febb643e21cf4cf77ab6f13fdeaaa6c548a24a30) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/febb643e21cf4cf77ab6f13fdeaaa6c548a24a30..pull/563060/head))
Merge: [`cb852deda0b1ff542e2ccdefa097562f205c1091`](https://github.com/NixOS/nixpkgs/commit/cb852deda0b1ff542e2ccdefa097562f205c1091)

Logs: https://github.com/aciceri/nixpkgs-review-gha/actions/runs/36240214704/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/ar41dylvjhcgmfjakj89v24mcdg43ka1-python3.13-tree-sitter-tcl-0+unstable20260805-dist \
  /nix/store/br3pzza4wqndz9dvprsvjc8lqzsdc3vs-evil-helix-20250915 \
  /nix/store/xl0sylj8an45inasqh29971pr4yjfwj6-helix-25.07.1 \
  /nix/store/8xj3d91hdd5zmpcz8chbqc06n4illwff-tree-sitter-tcl-0-unstable-2026-08-05 \
  /nix/store/z58ryrz16lnjhjcsbvksdr890bxjc2l8-python3.14-tree-sitter-tcl-0+unstable20260805 \
  /nix/store/rpn12din0lg9m28231zazhdhq4sj3ymn-steelix-0-unstable-2026-05-21 \
  /nix/store/p21b8ysxq3qlsawvvzdyi1fs3w8blx7d-python3.14-tree-sitter-tcl-0+unstable20260805-dist \
  /nix/store/qh6xxmf8ldbz78iwnfh3q58llzcinicb-python3.13-tree-sitter-tcl-0+unstable20260805 \
  /nix/store/w5crhh58sdsy0lnghxaqd0phm3gjl613-diffsitter-0.8.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/m70964xdh5r4y57dx3acz1a802cp331k-python3.14-tree-sitter-tcl-0+unstable20260805 \
  /nix/store/iyx2nl6ngcp4hwdy2kv8z46ycxi3ahrp-python3.13-tree-sitter-tcl-0+unstable20260805 \
  /nix/store/njv4bxbwwdz5jq4g6f1hd8b13ha2n5n9-python3.13-tree-sitter-tcl-0+unstable20260805-dist \
  /nix/store/j7cf00d4ygfb0m4azkxdx4yjn2ymavyd-steelix-0-unstable-2026-05-21 \
  /nix/store/nzlqq90v501vv3z8vbch33h8pfcd88c7-diffsitter-0.8.4 \
  /nix/store/zb8wyyl45iiz115pxanml93gagg2z8hl-evil-helix-20250915 \
  /nix/store/05r9pkkc53cp7cwz3rgfw91phb6nfwsa-python3.14-tree-sitter-tcl-0+unstable20260805-dist \
  /nix/store/b8b86q9l3cr4npx4c3pbsv8vky3sdrir-helix-25.07.1 \
  /nix/store/kvkyfcbzxf9cc54g565xgmz7nyl7hdbl-tree-sitter-tcl-0-unstable-2026-08-05
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/w9wgkyvxn59ac575rh655v3q4s09kr6r-helix-25.07.1 \
  /nix/store/g6i8rjv33srff5j42jnakhv8kydz5vi8-python3.14-tree-sitter-tcl-0+unstable20260805-dist \
  /nix/store/asrwf43mghylqq86x1w5kq9p9wdwl7bz-steelix-0-unstable-2026-05-21 \
  /nix/store/3mdimpkrdrv32jzdpbg7jf7zgj059kb8-evil-helix-20250915 \
  /nix/store/alc14ylnwz9ajipk9l69qv2011ddj89c-python3.13-tree-sitter-tcl-0+unstable20260805 \
  /nix/store/xgd7098ra04wb0v2nn453pvw5mixskk0-tree-sitter-tcl-0-unstable-2026-08-05 \
  /nix/store/f1v6jmp9x5qxpk0p9wkv4jzxdvpq93jd-diffsitter-0.8.4 \
  /nix/store/i0caa6d50n1wpnvja9n4qjxdlys26qk4-python3.13-tree-sitter-tcl-0+unstable20260805-dist \
  /nix/store/r2jba3y1vzlc4arw8lrcwa2a31w23h9r-python3.14-tree-sitter-tcl-0+unstable20260805
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- diffsitter
- evil-helix
- helix
- steelix
- tree-sitter-grammars.tree-sitter-tcl
- python314Packages.tree-sitter-grammars.tree-sitter-tcl
- python313Packages.tree-sitter-grammars.tree-sitter-tcl

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- diffsitter
- evil-helix
- helix
- steelix
- tree-sitter-grammars.tree-sitter-tcl
- python313Packages.tree-sitter-grammars.tree-sitter-tcl
- python314Packages.tree-sitter-grammars.tree-sitter-tcl

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 7 packages built:

- diffsitter
- evil-helix
- helix
- python313Packages.tree-sitter-grammars.tree-sitter-tcl
- python314Packages.tree-sitter-grammars.tree-sitter-tcl
- steelix
- tree-sitter-grammars.tree-sitter-tcl
