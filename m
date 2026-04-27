From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arelle: 2.38.7 -> 2.39.10
Date: Mon, 27 Apr 2026 20:38:28 +0000
Message-ID: <514136.c4330291157@nixpkgs.nixlore.dev>
In-Reply-To: <514136@nixpkgs.nixlore.dev>
References: <514136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514136#issuecomment-4330291157
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 514136`
Commit: [`32594ebcb2f3ae77b2c846f2117f23c020695810`](https://github.com/NixOS/nixpkgs/commit/32594ebcb2f3ae77b2c846f2117f23c020695810) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/32594ebcb2f3ae77b2c846f2117f23c020695810..pull/514136/head))
Merge: [`af50d3c4932fc59a6a7402e2f00092881a90bba6`](https://github.com/NixOS/nixpkgs/commit/af50d3c4932fc59a6a7402e2f00092881a90bba6)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25017169498

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-514136-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/hakfmyr3ylhkzw13s1lbwdmwrlkk8xbn-python3.13-arelle-2.39.10 \
  /nix/store/ykpgkyfh74li9a95zk1m1nqxl4a8hkb7-python3.13-arelle-2.39.10-dist \
  /nix/store/d8ypv1d60f1djplhnjvs7sxxla431x5c-python3.13-arelle-2.39.10-doc \
  /nix/store/xm8ah147kbwim2kdj0l4hnp3h6zmv9jh-python3.13-arelle-headless-2.39.10 \
  /nix/store/a1qc8h8bgd73g31112hy1mk5kx2nbd7i-python3.13-arelle-headless-2.39.10-dist \
  /nix/store/9636lpkmn19m8k5vas8l17q8sv40ynn3-python3.13-arelle-headless-2.39.10-doc \
  /nix/store/1q7w6bwa39b4k3063dnw276w074698rv-python3.14-arelle-headless-2.39.10 \
  /nix/store/as9af6ij9z51acj723d2fcrhrbmsscyy-python3.14-arelle-headless-2.39.10-dist \
  /nix/store/mavsz275rdj02nc43l0dshnj1gmy4fj5-python3.14-arelle-headless-2.39.10-doc \
  /nix/store/94bp48qb6bkcw7zxndr34jqjq8vdl6l1-python3.14-arelle-2.39.10 \
  /nix/store/lc2076w5r2vasmhycz7k98g5rp2js7j7-python3.14-arelle-2.39.10-dist \
  /nix/store/6l78crb1cjd00fdmikrhkafw884hvmjg-python3.14-arelle-2.39.10-doc
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-514136-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/39s81zy52p7xlhdgw5w8fm4mw4mjby2l-python3.13-arelle-2.39.10 \
  /nix/store/w65i1rd6smhhjz6dyysadljakcaqnb5g-python3.13-arelle-2.39.10-dist \
  /nix/store/5mvari73rdgxsd5jpc1cn9d2fl72n0n2-python3.13-arelle-2.39.10-doc \
  /nix/store/6qiwakz2rzivnwnzk18mcbs4niqyvlz4-python3.13-arelle-headless-2.39.10 \
  /nix/store/cpvzg2lxyzxri46mz8bsywixck0x2a9r-python3.13-arelle-headless-2.39.10-dist \
  /nix/store/650g6711pcvibkzs3iczm5h4l57m7ywz-python3.13-arelle-headless-2.39.10-doc \
  /nix/store/cyd6ix606i9k9gghgvi4hhbdpbk6d0v4-python3.14-arelle-2.39.10 \
  /nix/store/5r18s2dnl5lk015f51fz9xg1r3jkrgg1-python3.14-arelle-headless-2.39.10 \
  /nix/store/p4pr23dmga7k4xr32x01a9pfk8axwa5j-python3.14-arelle-headless-2.39.10-dist \
  /nix/store/2rsr1ynn20p0cw6ifbi9qlnzhr5ghsrn-python3.14-arelle-headless-2.39.10-doc \
  /nix/store/zqzxli68rysnm4baiwyckwya43p66djh-python3.14-arelle-2.39.10-dist \
  /nix/store/qdancxbkmhdqvsdlfzhrpbspy89flhsg-python3.14-arelle-2.39.10-doc
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-514136-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/s62zzqqimhii02r3idfs8rvn9hgfgkif-python3.13-arelle-2.39.10 \
  /nix/store/g4p5iwxznwfvqvjwdhl72zdz6xg9zh4s-python3.13-arelle-2.39.10-dist \
  /nix/store/5ls29a1w291b7cjidjgkq6yradxmyxvn-python3.13-arelle-2.39.10-doc \
  /nix/store/cch0jbis0gb67pcpx2pbhckqf436fjvk-python3.13-arelle-headless-2.39.10 \
  /nix/store/p5wiy68j4hylhxxvsg1k0h5whv218wpw-python3.13-arelle-headless-2.39.10-dist \
  /nix/store/a1lq2gighzkvsfn47ip186rc2nmj1nqd-python3.13-arelle-headless-2.39.10-doc \
  /nix/store/0z697h8mr78r7zgk0mkf78aw6nh0w8k6-python3.14-arelle-headless-2.39.10 \
  /nix/store/bxam88xwbmiamidlajp7zf0a35px5wr9-python3.14-arelle-headless-2.39.10-dist \
  /nix/store/x22ncgfsa8qrc6kn9gm8f6wmzwqmn7qb-python3.14-arelle-headless-2.39.10-doc \
  /nix/store/yxq853z0ip1f2mmw29dvzizbwni05k9w-python3.14-arelle-2.39.10 \
  /nix/store/n3l1lps30d56ak41cj9aqppfifx2iljd-python3.14-arelle-2.39.10-dist \
  /nix/store/vadh0w8lh6g04s7igk8msq7nbzmvs8xj-python3.14-arelle-2.39.10-doc
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-514136-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/68r07cbyhb0jy42r9y7smqxj6b5l2w6x-python3.13-arelle-2.39.10 \
  /nix/store/xpv8mcvnd5jwi6xps9qbvjpi56x937x8-python3.13-arelle-2.39.10-dist \
  /nix/store/9qnbikhdii2qlbflzw6sfha2lawzh4sn-python3.13-arelle-2.39.10-doc \
  /nix/store/wvlsx5n0ccf0gsa9n76dzq54s5mys8v0-python3.13-arelle-headless-2.39.10 \
  /nix/store/p1sm0gcqsdcihhhzw14bdhcjnmlwg49a-python3.13-arelle-headless-2.39.10-dist \
  /nix/store/0fgm425nhy02brxv8fx6b2b1lv6xbs48-python3.13-arelle-headless-2.39.10-doc \
  /nix/store/wb6lngdbx0crn34s8aq4z5khgxjxds94-python3.14-arelle-2.39.10 \
  /nix/store/cnrrifbfiwm5y5mdzxglan70jmbqspzl-python3.14-arelle-headless-2.39.10 \
  /nix/store/70h85as4rkx4wimvk93s7mcg9kaksz6g-python3.14-arelle-headless-2.39.10-dist \
  /nix/store/w272yxapvqlp5y9mcrmcyyjfx9f3msh8-python3.14-arelle-headless-2.39.10-doc \
  /nix/store/w7vx0aw5na7lgzy1gnyr3s4wjkj3mpb6-python3.14-arelle-2.39.10-dist \
  /nix/store/s1p68bapb6d4q82ni3c4ma8cff8rzq1l-python3.14-arelle-2.39.10-doc
```
---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

- arelle (python313Packages.arelle)
- arelle.dist (python313Packages.arelle.dist)
- arelle.doc (python313Packages.arelle.doc)
- python313Packages.arelle-headless
- python313Packages.arelle-headless.dist
- python313Packages.arelle-headless.doc
- python314Packages.arelle
- python314Packages.arelle-headless
- python314Packages.arelle-headless.dist
- python314Packages.arelle-headless.doc
- python314Packages.arelle.dist
- python314Packages.arelle.doc

---
### `aarch64-linux`

  :white_check_mark: 12 packages built:

- arelle (python313Packages.arelle)
- arelle.dist (python313Packages.arelle.dist)
- arelle.doc (python313Packages.arelle.doc)
- python313Packages.arelle-headless
- python313Packages.arelle-headless.dist
- python313Packages.arelle-headless.doc
- python314Packages.arelle
- python314Packages.arelle-headless
- python314Packages.arelle-headless.dist
- python314Packages.arelle-headless.doc
- python314Packages.arelle.dist
- python314Packages.arelle.doc

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 12 packages built:

- arelle (python313Packages.arelle)
- arelle.dist (python313Packages.arelle.dist)
- arelle.doc (python313Packages.arelle.doc)
- python313Packages.arelle-headless
- python313Packages.arelle-headless.dist
- python313Packages.arelle-headless.doc
- python314Packages.arelle
- python314Packages.arelle-headless
- python314Packages.arelle-headless.dist
- python314Packages.arelle-headless.doc
- python314Packages.arelle.dist
- python314Packages.arelle.doc

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 12 packages built:

- arelle (python313Packages.arelle)
- arelle.dist (python313Packages.arelle.dist)
- arelle.doc (python313Packages.arelle.doc)
- python313Packages.arelle-headless
- python313Packages.arelle-headless.dist
- python313Packages.arelle-headless.doc
- python314Packages.arelle
- python314Packages.arelle-headless
- python314Packages.arelle-headless.dist
- python314Packages.arelle-headless.doc
- python314Packages.arelle.dist
- python314Packages.arelle.doc
