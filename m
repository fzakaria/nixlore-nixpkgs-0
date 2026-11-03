From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyfaup-rs: 0.4.27 -> 0.4.28
Date: Tue, 03 Nov 2026 06:28:01 +0000
Message-ID: <582241.c6597035074@nixpkgs.nixlore.dev>
In-Reply-To: <582241@nixpkgs.nixlore.dev>
References: <582241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582241#issuecomment-6597035074
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582241`
Commit: [`46d851f26984a3983085769d67402304d205ebb3`](https://github.com/NixOS/nixpkgs/commit/46d851f26984a3983085769d67402304d205ebb3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/46d851f26984a3983085769d67402304d205ebb3..pull/582241/head))
Merge: [`27ae1647842e7a57bdb1092b8437827ec809422f`](https://github.com/NixOS/nixpkgs/commit/27ae1647842e7a57bdb1092b8437827ec809422f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41588136283/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k9jcwllr6if0lpslbkcffg21k8qsphqn-python3.13-pyfaup-rs-0.4.28-dist \
  /nix/store/grg4j28akjv7a3mnmlr77r20j6dcq441-python3.14-pymisp-2.5.34.4-dist \
  /nix/store/bsn1safnylqa58jg6c5hwmxf7fq6077l-python3.14-playwrightcapture-1.41.2-dist \
  /nix/store/aw4k88gynrpikk8kifdx4w1axcq2i53d-python3.13-pymisp-2.5.34.4 \
  /nix/store/z07ci4r4zjvxs59af1zw4alf1am8ybka-python3.13-lacuscore-1.26.1-dist \
  /nix/store/bkv7ac8m5hpw3zzhir6qbkf2dar14j3m-lacus-1.14.0 \
  /nix/store/14bazxppc1si3shkmhw3kxj4a5iblr9h-python3.14-lacuscore-1.26.1-dist \
  /nix/store/drfs3gy33rvc71fzgxkd04flij1dpl6p-python3.13-lacuscore-1.26.1 \
  /nix/store/hmlqvdpf6asxgx26wf8i1qav659sn1sw-python3.13-playwrightcapture-1.41.2-dist \
  /nix/store/j59jlspgq2r0szfbzlqx88gxvkc70jz5-python3.14-lacuscore-1.26.1 \
  /nix/store/r8d8a8sy2x9dci882fhh6q1arwygnrc4-python3.14-playwrightcapture-1.41.2 \
  /nix/store/vg49x9gwv74k6rkrap226zyiym37hxc6-python3.13-playwrightcapture-1.41.2 \
  /nix/store/dnrvyrv0cgksvwy711wrfvr9zsk41l17-python3.13-pymisp-2.5.34.4-dist \
  /nix/store/vww6s299cylalhfiz7z2y485kb34njpn-python3.14-pyfaup-rs-0.4.28-dist \
  /nix/store/fwqpyj454zaklmrkpj27vmy4bvdplq2n-python3.14-pyfaup-rs-0.4.28 \
  /nix/store/z90x89lkplf0n2cfhf7sdl2bixcr7qyy-lacus-1.14.0-dist \
  /nix/store/w1hgm1568rjmc32r9g90i5zkgf2l2gbs-python3.13-pyfaup-rs-0.4.28 \
  /nix/store/ga8svg46hsidqaqmvf3fihgi234x78cy-python3.14-pymisp-2.5.34.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/advkl2pdsdlzp3ql7p332svlnkrfpcnn-python3.14-pymisp-2.5.34.4-dist \
  /nix/store/4gw5c81x2r59pxdd6anm2n8j5w8fyg89-lacus-1.14.0-dist \
  /nix/store/5cp8ysjxcg6mxz4jhcdlkx37zmq3akai-python3.14-pyfaup-rs-0.4.28-dist \
  /nix/store/ba1jkgjl89p3f8v9cq1ifj2545wvsrav-python3.13-pyfaup-rs-0.4.28-dist \
  /nix/store/zasvjdx3y31k1g1mhpr5v0qx9vlszadi-python3.13-lacuscore-1.26.1 \
  /nix/store/ai0aicn9045ydym0qidvia09zsn5072r-python3.13-pyfaup-rs-0.4.28 \
  /nix/store/4sarr29m6j2cyqwik2x0sbsgkkda6qiz-python3.13-pymisp-2.5.34.4-dist \
  /nix/store/xy79ciir0f6avvg6myq09yc2iqiajwd3-python3.13-lacuscore-1.26.1-dist \
  /nix/store/f24hc18lpmn4sdb9k5a3qrhgm9wdv4wn-python3.14-lacuscore-1.26.1-dist \
  /nix/store/6cm2c6p8hazjvcsxj041471q4iiyn57a-lacus-1.14.0 \
  /nix/store/zmw6xzvmx70bcw7cnz3g5wy4m6nf90ah-python3.13-playwrightcapture-1.41.2 \
  /nix/store/gwx2dbkppdgi1a2p6m2vyxcgbfg9gp5w-python3.14-pyfaup-rs-0.4.28 \
  /nix/store/x9r331fxj0zqhriyn702a4yi24dlv05c-python3.13-pymisp-2.5.34.4 \
  /nix/store/0l1wqpbadfysdhs4c62ff9p940pnxnli-python3.14-playwrightcapture-1.41.2-dist \
  /nix/store/w9mrjkyvqz866c99qlllyrnblrnsv2w2-python3.14-lacuscore-1.26.1 \
  /nix/store/iiwxrnbbhjrjgk8lywsm14jz5bxlq6rb-python3.14-playwrightcapture-1.41.2 \
  /nix/store/vqd5wvq68sy6c85lqihx3i52rx8q9n3h-python3.14-pymisp-2.5.34.4 \
  /nix/store/67zbyandis1hqhjs440d6gdxc6v6p1c6-python3.13-playwrightcapture-1.41.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fi280d1gph8yc5bcymkajl3hkl3b51v1-python3.13-pyfaup-rs-0.4.28-dist \
  /nix/store/z1qdcarwpb63yx8i8rrcjf2l5apw70mq-python3.14-playwrightcapture-1.41.2-dist \
  /nix/store/m725dy6nc96p6ibs11zc5112h0fvcd4x-python3.14-pyfaup-rs-0.4.28-dist \
  /nix/store/8ry727rjb6wcici2wngaixrdwdyfx8l4-python3.14-playwrightcapture-1.41.2 \
  /nix/store/8zqkdnqfjsb1v9d54gn8ick7jnjdv9dl-lacus-1.14.0-dist \
  /nix/store/6hfhivqdx16w2i7mnvy91xmjx7gcpsam-python3.14-pymisp-2.5.34.4-dist \
  /nix/store/dbrwins5n4aa2gbxz51m3zj9wrga1y45-python3.13-pymisp-2.5.34.4-dist \
  /nix/store/jdhsjcw76bmzsp8d6bi8npzmqcasn1ai-python3.13-pymisp-2.5.34.4 \
  /nix/store/m84ks3qaj28yx1mwspf7nzf02l6bbqii-python3.13-playwrightcapture-1.41.2 \
  /nix/store/gk1hhig1i2gq5s4rz543ni9jnf865fhk-python3.14-pymisp-2.5.34.4 \
  /nix/store/0fg97ag07k163fj5gy2ymif5fz7mfm0k-python3.13-lacuscore-1.26.1-dist \
  /nix/store/badsc7cyg0mrwyqhikwzjhbr52n158xx-python3.13-lacuscore-1.26.1 \
  /nix/store/gj586b11688j1mn5hh7psn7h18q171s1-lacus-1.14.0 \
  /nix/store/i1c1f87lwkz87vhxr1f9qxg3d7lny0v6-python3.14-lacuscore-1.26.1-dist \
  /nix/store/hdl265g2vkrcv9k48pcif8b7pik9xrz5-python3.14-pyfaup-rs-0.4.28 \
  /nix/store/8fahk3dypd3vz2d41s49y4yy54s3hand-python3.13-pyfaup-rs-0.4.28 \
  /nix/store/klhaq615qvb79h7xsqd3vww4mnyxb4gn-python3.14-lacuscore-1.26.1 \
  /nix/store/jprkn07yadyqimdhqrhap2v6a1zqh3qw-python3.13-playwrightcapture-1.41.2-dist
```
---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- python313Packages.playwrightcapture
- python313Packages.pyfaup-rs
- python313Packages.pymisp
- python314Packages.lacuscore
- python314Packages.playwrightcapture
- python314Packages.pyfaup-rs
- lacus
- python314Packages.pymisp
- python313Packages.lacuscore

---
### `aarch64-linux`

  :white_check_mark: 9 packages built:

- python313Packages.playwrightcapture
- python313Packages.pyfaup-rs
- python313Packages.pymisp
- python313Packages.lacuscore
- python314Packages.lacuscore
- python314Packages.pyfaup-rs
- lacus
- python314Packages.playwrightcapture
- python314Packages.pymisp

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 9 packages built:

- lacus
- python313Packages.lacuscore
- python313Packages.playwrightcapture
- python313Packages.pyfaup-rs
- python313Packages.pymisp
- python314Packages.lacuscore
- python314Packages.playwrightcapture
- python314Packages.pyfaup-rs
- python314Packages.pymisp
