From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.semchunk: 4.0.0 -> 4.1.0; python3Packages.{mpire,sphinx-versions,sphinxcontrib-images}: remove
Date: Mon, 22 Jun 2026 12:58:41 +0000
Message-ID: <534195.c4768531255@nixpkgs.nixlore.dev>
In-Reply-To: <534195@nixpkgs.nixlore.dev>
References: <534195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534195#issuecomment-4768531255
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 534195`
Commit: [`bf9e35108a10709bba98d1dbcbae0d8587cd28ca`](https://github.com/NixOS/nixpkgs/commit/bf9e35108a10709bba98d1dbcbae0d8587cd28ca) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bf9e35108a10709bba98d1dbcbae0d8587cd28ca..pull/534195/head))
Merge: [`6484226d2e87d5c8e7f6b62496366f3eaacd4600`](https://github.com/NixOS/nixpkgs/commit/6484226d2e87d5c8e7f6b62496366f3eaacd4600)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27953911895/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/w45sgvis8pfz7x9naa0jzjnnvx9xj63f-python3.13-docling-core-2.73.0-dist \
  /nix/store/n702w8n39xh65bsnhxajbfpqvialjgj0-python3.14-semchunk-4.1.0 \
  /nix/store/m8yfpavj4byxmfr4ky4r0r8xlrfxik5y-python3.14-docling-ibm-models-3.13.2-dist \
  /nix/store/m9ql5mrarfni74myd3qlsyr7gd5dzd6v-python3.13-llama-index-node-parser-docling-0.4.2 \
  /nix/store/d6sfjf6x5kqjkfn104y0jznkpq7prnqq-python3.14-deepsearch-toolkit-2.0.1-dist \
  /nix/store/xv2vxib8c6gmbh8v0d11bggny3lwg9y6-python3.14-docling-core-2.73.0 \
  /nix/store/17rcqmmd7wyg03czpidg9hrjw0292vmc-nixpkgs-manual-26.11 \
  /nix/store/fs2qalgvgdf04bqvsgxv8c2bb61q76dc-python3.13-docling-ibm-models-3.13.2 \
  /nix/store/43dnwyqrd833al0xcn6a8dw0sbdc01a0-python3.13-deepsearch-toolkit-2.0.1 \
  /nix/store/5hbi6xpr65mfpp4r5ir6vnp0i421miq7-python3.13-semchunk-4.1.0 \
  /nix/store/hfs9bcqw1xvvkmil0k6r0sszqy9k2v3z-python3.13-llama-index-node-parser-docling-0.4.2-dist \
  /nix/store/7dfnbk9pvqswg6566gr4k1mnc8i6a3s2-python3.13-docling-core-2.73.0 \
  /nix/store/w28rrbrn08z0p2irnaxi6mn1ygap2g3q-python3.13-deepsearch-toolkit-2.0.1-dist \
  /nix/store/h8n28sa1z4ygm1zgis8wxqbn9jq84z6l-python3.13-docling-ibm-models-3.13.2-dist \
  /nix/store/nmysa5462b95k7m2c8kkk5mny7kj1x30-python3.14-semchunk-4.1.0-dist \
  /nix/store/3cv2ywlgdg3cbw48v5ldyds1w56nx6h0-python3.14-docling-ibm-models-3.13.2 \
  /nix/store/p1rncgmx0vlxn2cr0zgnqjdsdmzilcpw-python3.14-deepsearch-toolkit-2.0.1 \
  /nix/store/d8gkih5kjyg6xxifjhbj3bz28fy14vy3-python3.14-docling-core-2.73.0-dist \
  /nix/store/jq05763p06xwhxrnlvx4b9a514s8xkcw-python3.13-semchunk-4.1.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/5bz173qhxmxnnkgyp2hxxwf6gm4fr1pg-python3.14-docling-core-2.73.0-dist \
  /nix/store/g4738pkd74v7i3758zdspj8zrii0f6lq-python3.13-semchunk-4.1.0-dist \
  /nix/store/b19m131q4q052kfa8n2dlbwrzvaflfmk-python3.13-llama-index-node-parser-docling-0.4.2-dist \
  /nix/store/pbvkfwlglr5alnyj2np3si4dig420wxb-python3.13-deepsearch-toolkit-2.0.1-dist \
  /nix/store/kmjkb4q470dazhwnfsm4fpb1lz6wwnq0-python3.13-docling-core-2.73.0 \
  /nix/store/lfkpvi50x11hq7vrc4zjikxv80faykzz-python3.14-deepsearch-toolkit-2.0.1-dist \
  /nix/store/5i3ds90pxm3kqksafxaqlb9jrs2yinnx-python3.13-docling-ibm-models-3.13.2 \
  /nix/store/pvwz8h805gr2mqwb5yn3iqddjdg66dgq-python3.13-semchunk-4.1.0 \
  /nix/store/n3zx3xzqxv11qkya9jb7jmz0g3lzh756-python3.13-deepsearch-toolkit-2.0.1 \
  /nix/store/d9a05a375z2ljq6517jjsbaypm61ad8y-python3.14-docling-core-2.73.0 \
  /nix/store/y9s4sldad5ydxzqdkzvkxvj7w7bzh1lj-nixpkgs-manual-26.11 \
  /nix/store/k1mlyl3lzvga9z3srckvsf95xc9nf8y5-python3.13-docling-core-2.73.0-dist \
  /nix/store/d68zfw1ryw8n7g2pg4922g68kdwvcv29-python3.14-docling-ibm-models-3.13.2 \
  /nix/store/phdxawpxgzxjqhgm867aj00km2z1qy9s-python3.14-semchunk-4.1.0-dist \
  /nix/store/hbvrfw54v4wbay18xlbyav3gmvpxv8j3-python3.14-docling-ibm-models-3.13.2-dist \
  /nix/store/f5ppdz2abz1dirg5qj1csikzh29qrd9i-python3.13-docling-ibm-models-3.13.2-dist \
  /nix/store/na1p6k5iabvpyf25567gkc6255g5bkvq-python3.14-deepsearch-toolkit-2.0.1 \
  /nix/store/f7bgpd9ysbsjna09b2h6zms66jj8m8cv-python3.14-semchunk-4.1.0 \
  /nix/store/7rpgr8yz1rkzbiq73hcx681gji714bpw-python3.13-llama-index-node-parser-docling-0.4.2
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/5jgvij2r57ydrffjw92qvsmfxnkyn6cm-nixpkgs-manual-26.11 \
  /nix/store/xkpzi0l6a12afswf9sj4ya73n02754ws-python3.13-semchunk-4.1.0-dist \
  /nix/store/7wwdm383wvnpxn5kdyz33b3778ahd72x-python3.14-semchunk-4.1.0 \
  /nix/store/8fjw24b0838pnmymg9dvd5rxafwk3v0g-python3.14-semchunk-4.1.0-dist \
  /nix/store/17k88r180vahjmfxsqlvifsj8ffyzyvj-python3.13-semchunk-4.1.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/5sc0gyln3dc0bfqhkd4i7zs6fpdanr4x-python3.13-llama-index-node-parser-docling-0.4.2 \
  /nix/store/xv9rwpcz3wrrlfa5anlxvcjllhwlxgwk-python3.13-llama-index-node-parser-docling-0.4.2-dist \
  /nix/store/gyjq7z5fkds8cv4n91qjjpf1ccc6shc9-python3.13-docling-core-2.73.0 \
  /nix/store/50zkb0c05bvm597jgj6mws7ppclpki72-python3.14-docling-core-2.73.0-dist \
  /nix/store/c55nzidcfwng6700lap2xl11qzi0a8a2-nixpkgs-manual-26.11 \
  /nix/store/drvkby3pb90wc7vdy819v34fknqh93l0-python3.13-docling-ibm-models-3.13.2 \
  /nix/store/26m22dqgihmf1myncsgav4wp8593sd0p-python3.14-docling-ibm-models-3.13.2 \
  /nix/store/9vrkckdfxgdlm3356r1g6jnlnkhhvag3-python3.13-docling-core-2.73.0-dist \
  /nix/store/53ia07k4gb4g8i1wkjm5w3s8larv1hpl-python3.13-semchunk-4.1.0 \
  /nix/store/i1l0i4z6f4r4mvn7jz8vcxmshv99910g-python3.14-deepsearch-toolkit-2.0.1-dist \
  /nix/store/lyffgpmxqdch32xhq9szi6ryqczbqkhf-python3.14-docling-ibm-models-3.13.2-dist \
  /nix/store/967bz7aig7hm61k1r3qfj9ljppv0avhm-python3.14-deepsearch-toolkit-2.0.1 \
  /nix/store/hs994s8r0wf0ky23m3i516dm1wn94505-python3.13-deepsearch-toolkit-2.0.1 \
  /nix/store/yp66hgvmgm0c8gv9z91vfmynx9dlzfqv-python3.13-docling-ibm-models-3.13.2-dist \
  /nix/store/q7v8acmzhy2drav46qjn59y7sfbrmlk4-python3.14-semchunk-4.1.0 \
  /nix/store/n76x0alfqgkjdm8awi6z6jyk1f0dx7ab-python3.14-semchunk-4.1.0-dist \
  /nix/store/cil60m7n9z7awm34c66amq47as5hv1c9-python3.13-semchunk-4.1.0-dist \
  /nix/store/320cz486sg77z44f891p84jshhvcjb1x-python3.13-deepsearch-toolkit-2.0.1-dist \
  /nix/store/hffrxnqgb9a2lj3lv0kf5lzhck5mrmdm-python3.14-docling-core-2.73.0
```
---
### `x86_64-linux`
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:white_check_mark: 10 packages built:

- nixpkgs-manual
- python313Packages.deepsearch-toolkit
- python313Packages.docling-core
- python313Packages.docling-ibm-models
- python313Packages.llama-index-node-parser-docling
- python313Packages.semchunk
- python314Packages.deepsearch-toolkit
- python314Packages.docling-core
- python314Packages.docling-ibm-models
- python314Packages.semchunk

---
### `aarch64-linux`
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:white_check_mark: 10 packages built:

- nixpkgs-manual
- python313Packages.deepsearch-toolkit
- python313Packages.docling-core
- python313Packages.docling-ibm-models
- python313Packages.llama-index-node-parser-docling
- python313Packages.semchunk
- python314Packages.deepsearch-toolkit
- python314Packages.docling-core
- python314Packages.docling-ibm-models
- python314Packages.semchunk

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 3 packages built:

- nixpkgs-manual
- python313Packages.semchunk
- python314Packages.semchunk

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 10 packages built:

- nixpkgs-manual
- python313Packages.deepsearch-toolkit
- python313Packages.docling-core
- python313Packages.docling-ibm-models
- python313Packages.llama-index-node-parser-docling
- python313Packages.semchunk
- python314Packages.deepsearch-toolkit
- python314Packages.docling-core
- python314Packages.docling-ibm-models
- python314Packages.semchunk
