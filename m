From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.postgis: build with upgrade scripts
Date: Sun, 30 Nov 2025 19:48:06 +0000
Message-ID: <466634.c3593213835@nixpkgs.nixlore.dev>
In-Reply-To: <466634@nixpkgs.nixlore.dev>
References: <466634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466634#issuecomment-3593213835
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 466634`
Commit: [`ade59e6aa395cd2dc95a49f7e02d0d2cb910e219`](https://github.com/NixOS/nixpkgs/commit/ade59e6aa395cd2dc95a49f7e02d0d2cb910e219) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ade59e6aa395cd2dc95a49f7e02d0d2cb910e219..pull/466634/head))
Merge: [`19b32d5e53258e87fb286c2132ef5e83bb94d749`](https://github.com/NixOS/nixpkgs/commit/19b32d5e53258e87fb286c2132ef5e83bb94d749)

Logs: https://github.com/imincik/nixpkgs-review-gha/actions/runs/19803506091

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-466634-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/zgqpp1zf0w26gmd1vnzjv27is710jsin-froide-0-unstable-2025-09-10 \
  /nix/store/qpvjwxihyixsikzp42fzfra74x6r6rad-froide-0-unstable-2025-09-10-dist \
  /nix/store/5gbivggs9vkndc0mfmkdma3yjfkyhada-postgis-3.6.1 \
  /nix/store/jiyhwpsazcfqzcx6hzjmq0pl7sxjnc9q-postgis-3.6.1-doc \
  /nix/store/8n9qii3cn0fi8y597vpbq690agihik7z-postgis-3.6.1 \
  /nix/store/r8bg1h9a4kfq660ajyhrzzvl7lvpd9fa-postgis-3.6.1-doc \
  /nix/store/f69691b53frrwgirxwnf02kw725qwanf-postgis-3.6.1 \
  /nix/store/av67knvsxwc50ha018m8piaralrm8fxg-postgis-3.6.1-doc \
  /nix/store/v10kgfq1pj3aj98ky4mphm0nlnkfjcp6-postgis-3.6.1 \
  /nix/store/shrb9nmdh86vjyy7x32g70vqrskzx6kh-postgis-3.6.1-doc \
  /nix/store/rmdb614ygvap0hnad7pbhvps91v3jabg-postgis-3.6.1 \
  /nix/store/4f1i0slyb6mwymx5p7mm3zsj56vvbra1-postgis-3.6.1-doc \
  /nix/store/1kbk0wp2s38m1sy7aqf3szf4yksxprmf-froide-0-unstable-2025-09-10 \
  /nix/store/2gp8wlkzv02pwwhax15daafv4ykp1na6-froide-0-unstable-2025-09-10-dist \
  /nix/store/8m7yzr4zkj3f467ikfvwc0jkk9bpzm9n-umap-3.4.2 \
  /nix/store/ns577w6q8n6ayqf14wn9v5sfbq7rzx8b-umap-3.4.2-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-466634-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/q7idlvkbfa8gh2zq852xii2r1j2m5ssz-froide-0-unstable-2025-09-10 \
  /nix/store/pjqy11c845hfqz9ilbwfyhs6hkzw43ln-froide-0-unstable-2025-09-10-dist \
  /nix/store/ripczq03phmjsq5zvagk6pq6pw145w18-postgis-3.6.1 \
  /nix/store/7q8bz5k7djpqr44rqykk9lx6dwhj7165-postgis-3.6.1-doc \
  /nix/store/5cm8k64n2iq9zvmwz3dl22n84a32wlyi-postgis-3.6.1 \
  /nix/store/7z26fc2w7p5rlkj0mz0azwi0yzf9lj71-postgis-3.6.1-doc \
  /nix/store/06qlq8dkyc56b4ivs9s7fyg6rlizab1k-postgis-3.6.1 \
  /nix/store/5fww0907jhg6qsz5l7nzx184l6w21aya-postgis-3.6.1-doc \
  /nix/store/sgf76kr1abkk2l6wsvw9ah8l4crcw0fd-postgis-3.6.1 \
  /nix/store/hjc6shwckvd2njvz7ydac148wph5qckj-postgis-3.6.1-doc \
  /nix/store/8y7pjyf61vmj751r5l21kccknhgi30gy-postgis-3.6.1 \
  /nix/store/9dabdg7c4l2rg4xk416v26zi8drfx9kc-postgis-3.6.1-doc \
  /nix/store/b7aidks1vk91pk8g0hp3qximlj8jqzm9-froide-0-unstable-2025-09-10 \
  /nix/store/n9y3wwna43gpbr8z7f2dpgn5b339xysy-froide-0-unstable-2025-09-10-dist \
  /nix/store/48c81gm86ir3nfih81lgswvfhzhal0gj-umap-3.4.2 \
  /nix/store/ixcv98dxadb57gdn6hvmknmcplirmx2s-umap-3.4.2-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-466634-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/71ygcskwcisrz0zgr2zw5wxvcj1dkj0k-postgis-3.6.1 \
  /nix/store/iglj804xq49pdyw6lnldlp4dhg6v51hv-postgis-3.6.1-doc \
  /nix/store/ckwnxh0hr6jsh1mjgpyjjzvazfm9l044-postgis-3.6.1 \
  /nix/store/c0qb9dj9p28jfafqh6lrvq8d31viaihp-postgis-3.6.1-doc \
  /nix/store/78dmrxzmizqhw72k2ql7mscnfxmfc8ip-postgis-3.6.1 \
  /nix/store/jw6l1443aakdq53chsrpyjmh31syh3gy-postgis-3.6.1-doc \
  /nix/store/fihvg4ggw4wfqa422c128d1rp5n0mrf2-postgis-3.6.1 \
  /nix/store/wd90654lv9ni5aabrn8gwk4qdwazbgpf-postgis-3.6.1-doc \
  /nix/store/bn52nxjng30wdihrjg0d6gf5z1pkzjdm-postgis-3.6.1 \
  /nix/store/nbcmsfgngkairyxfysx68ibi7d5kpzny-postgis-3.6.1-doc
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-466634-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/bccgal5wdb3im6a9pnm4h6snhq4fpiil-postgis-3.6.1 \
  /nix/store/pa0095g6zladj67gg0gkp7m2vmnf5cqb-postgis-3.6.1-doc \
  /nix/store/hd7fpjqglqz60hb2zpsq36yw1w1hx4dl-postgis-3.6.1 \
  /nix/store/q2ilnsfk6yc6ay1zg4gchysqm7377mj7-postgis-3.6.1-doc \
  /nix/store/d9asfz06w9d8bs1alhqim300b76k6sww-postgis-3.6.1 \
  /nix/store/046k3m39wcq1m3rjqnc2rk7yz08jy6yc-postgis-3.6.1-doc \
  /nix/store/c7j5qlfinh84rqqq9knm22l851d4lbys-postgis-3.6.1 \
  /nix/store/vzxzdjy795hc8i9h8y4ilvfw8kzz2yf5-postgis-3.6.1-doc \
  /nix/store/ja3avlrk1jk4j5z8nal7isr2mj71r8j9-postgis-3.6.1 \
  /nix/store/02j64sf2gzfq4qzp1g9zb62x7mzf9lmi-postgis-3.6.1-doc
```
---
### `x86_64-linux`

  :white_check_mark: 16 packages built:

- froide (python313Packages.froide)
- froide.dist (python313Packages.froide.dist)
- postgresql14Packages.postgis
- postgresql14Packages.postgis.doc
- postgresql15Packages.postgis
- postgresql15Packages.postgis.doc
- postgresql16Packages.postgis
- postgresql16Packages.postgis.doc
- postgresqlPackages.postgis (postgresql17Packages.postgis)
- postgresqlPackages.postgis.doc (postgresql17Packages.postgis.doc)
- postgresql18Packages.postgis
- postgresql18Packages.postgis.doc
- python312Packages.froide
- python312Packages.froide.dist
- umap
- umap.dist

---
### `aarch64-linux`

  :white_check_mark: 16 packages built:

- froide (python313Packages.froide)
- froide.dist (python313Packages.froide.dist)
- postgresql14Packages.postgis
- postgresql14Packages.postgis.doc
- postgresql15Packages.postgis
- postgresql15Packages.postgis.doc
- postgresql16Packages.postgis
- postgresql16Packages.postgis.doc
- postgresqlPackages.postgis (postgresql17Packages.postgis)
- postgresqlPackages.postgis.doc (postgresql17Packages.postgis.doc)
- postgresql18Packages.postgis
- postgresql18Packages.postgis.doc
- python312Packages.froide
- python312Packages.froide.dist
- umap
- umap.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 10 packages built:

- postgresql14Packages.postgis
- postgresql14Packages.postgis.doc
- postgresql15Packages.postgis
- postgresql15Packages.postgis.doc
- postgresql16Packages.postgis
- postgresql16Packages.postgis.doc
- postgresqlPackages.postgis (postgresql17Packages.postgis)
- postgresqlPackages.postgis.doc (postgresql17Packages.postgis.doc)
- postgresql18Packages.postgis
- postgresql18Packages.postgis.doc

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 10 packages built:

- postgresql14Packages.postgis
- postgresql14Packages.postgis.doc
- postgresql15Packages.postgis
- postgresql15Packages.postgis.doc
- postgresql16Packages.postgis
- postgresql16Packages.postgis.doc
- postgresqlPackages.postgis (postgresql17Packages.postgis)
- postgresqlPackages.postgis.doc (postgresql17Packages.postgis.doc)
- postgresql18Packages.postgis
- postgresql18Packages.postgis.doc
