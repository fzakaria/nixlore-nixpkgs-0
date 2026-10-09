From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-wesl: 0-unstable-2025-09-26 -> 0.1.0-unstable-2026-10-02
Date: Fri, 09 Oct 2026 11:28:14 +0000
Message-ID: <569653.c6079954328@nixpkgs.nixlore.dev>
In-Reply-To: <569653@nixpkgs.nixlore.dev>
References: <569653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569653#issuecomment-6079954328
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`8d5c5bd`](https://github.com/Defelo/nixpkgs-review-gha/commit/8d5c5bd327a182770c4c97f91d7e5c36455803d4))

Command: `nixpkgs-review pr 569653`
Commit: [`9ebc688dd605cc61a3ecddfd7ac5549d720aaeb4`](https://github.com/NixOS/nixpkgs/commit/9ebc688dd605cc61a3ecddfd7ac5549d720aaeb4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9ebc688dd605cc61a3ecddfd7ac5549d720aaeb4..pull/569653/head))
Merge: [`2a811c8240ba2231409d742431e9ac18c8ec022e`](https://github.com/NixOS/nixpkgs/commit/2a811c8240ba2231409d742431e9ac18c8ec022e)

Logs: https://github.com/aciceri/nixpkgs-review-gha/actions/runs/37922321347/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/64kf9j2wab01dp3lyynq8zjv4h319bgw-python3.14-tree-sitter-wesl-0.1.0+unstable20261002-dist \
  /nix/store/xgcm0k60zq4vm8ajpsydrnm6xjlqbgh6-evil-helix-20250915 \
  /nix/store/vqmn4pn1grca888x0ma57gd6b61f6apd-helix-25.07.1 \
  /nix/store/r1a1zhgwnlfvcar4dwj0c1r7lyz9i855-python3.13-tree-sitter-wesl-0.1.0+unstable20261002 \
  /nix/store/na3xc36w60pi5af37a0dv756cnnw7rzf-python3.13-tree-sitter-wesl-0.1.0+unstable20261002-dist \
  /nix/store/x516xyd1zw2nm5syq2aavid7lll9i93l-steelix-0-unstable-2026-09-26 \
  /nix/store/v2s85yxrppshnwbwiviljl8vw1ms354g-python3.14-tree-sitter-wesl-0.1.0+unstable20261002 \
  /nix/store/37k8jxzmziklv85dmnzl16j4m5b6wa5v-diffsitter-0.8.4 \
  /nix/store/qzwydpigzf4qp37w2c8cg2pdcgzps9if-tree-sitter-wesl-0.1.0-unstable-2026-10-02
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/h98zxxf4anah05a0d84xdfpihm0yadjv-python3.13-tree-sitter-wesl-0.1.0+unstable20261002-dist \
  /nix/store/qs9gcqnbngxdlh46pxdz5lk92x1gg6pk-steelix-0-unstable-2026-09-26 \
  /nix/store/yd8ykzb7qi774xjbzqarvkc6la9pv2zp-diffsitter-0.8.4 \
  /nix/store/53ijk79s3np9nd6rqr86ddy4x9j2y0av-evil-helix-20250915 \
  /nix/store/5qfky2n9lx1wyk47lhsf28xm2a4jlrwb-helix-25.07.1 \
  /nix/store/i6121vsbwp19lvl07y7misr62i8dbn2x-python3.14-tree-sitter-wesl-0.1.0+unstable20261002-dist \
  /nix/store/1hsa010sk4h9hcg5qrsxc48j821ksh4i-python3.13-tree-sitter-wesl-0.1.0+unstable20261002 \
  /nix/store/nv6l8sp6f5k4c6ahgnh6ayi1v4nnfjm9-tree-sitter-wesl-0.1.0-unstable-2026-10-02 \
  /nix/store/v78sygvvzp22xnsh6xv67wgryvfdmxir-python3.14-tree-sitter-wesl-0.1.0+unstable20261002
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/w3kwvgr7fcprqr2vj40xpvgcbc7sc2y2-helix-25.07.1 \
  /nix/store/4z7vsssghym67i74g14g4fqivx730rdq-steelix-0-unstable-2026-09-26 \
  /nix/store/3554h7ly5p1gbk8fwbm7kl9vkiqy0p6r-evil-helix-20250915 \
  /nix/store/nz4pxdn590ap2m51hi8r90kg65v2lbgm-python3.14-tree-sitter-wesl-0.1.0+unstable20261002-dist \
  /nix/store/2p6l703na9y65b4zz057cm3pfsla9kq7-diffsitter-0.8.4 \
  /nix/store/nymzjnybq0g3bfw0rs8dkddl2wv0cx1q-python3.13-tree-sitter-wesl-0.1.0+unstable20261002-dist \
  /nix/store/rglb9id0hd5gbfriv7zxcynz0d47w4wx-python3.13-tree-sitter-wesl-0.1.0+unstable20261002 \
  /nix/store/gi4xg512j5c66df78kq3y7c2ys06ggd5-tree-sitter-wesl-0.1.0-unstable-2026-10-02 \
  /nix/store/hnygv10ifwzk2ibq653fwws1vyhmpd6g-python3.14-tree-sitter-wesl-0.1.0+unstable20261002
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- evil-helix
- helix
- diffsitter
- steelix
- tree-sitter-grammars.tree-sitter-wesl
- python314Packages.tree-sitter-grammars.tree-sitter-wesl
- python313Packages.tree-sitter-grammars.tree-sitter-wesl

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- evil-helix
- helix
- diffsitter
- steelix
- tree-sitter-grammars.tree-sitter-wesl
- python314Packages.tree-sitter-grammars.tree-sitter-wesl
- python313Packages.tree-sitter-grammars.tree-sitter-wesl

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 7 packages built:

- diffsitter
- evil-helix
- helix
- python313Packages.tree-sitter-grammars.tree-sitter-wesl
- python314Packages.tree-sitter-grammars.tree-sitter-wesl
- steelix
- tree-sitter-grammars.tree-sitter-wesl
