From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.click-option-group: 0.5.9 -> 0.5.10
Date: Thu, 26 Nov 2026 03:24:10 +0000
Message-ID: <592967.c7181687287@nixpkgs.nixlore.dev>
In-Reply-To: <592967@nixpkgs.nixlore.dev>
References: <592967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592967#issuecomment-7181687287
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592967`
Commit: [`761a4f1344d7b3c1b7359ebfd39444b2e71fdb2e`](https://github.com/NixOS/nixpkgs/commit/761a4f1344d7b3c1b7359ebfd39444b2e71fdb2e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/761a4f1344d7b3c1b7359ebfd39444b2e71fdb2e..pull/592967/head))
Merge: [`a7de40d6004a81f2575e350c2e513b8f9661e3d1`](https://github.com/NixOS/nixpkgs/commit/a7de40d6004a81f2575e350c2e513b8f9661e3d1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45747525542/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2qpkk138s0ak9ldci5q5ss0cf8ckjrjy-python3.14-cloudsplaining-0.9.1 \
  /nix/store/k7lfjqinbrzwfadxlv4hc0198dfgr4yd-python3.14-typed-settings-25.3.0-dist \
  /nix/store/0c615zl2xx96kl0qc5qqcr1hn21648qv-checkov-3.4.5-dist \
  /nix/store/ki8kjhjzgirgnqimkmlxya9fa03ycxn3-python3.14-subliminal-2.8.0 \
  /nix/store/bb5i0d7kraskh22nmhdbyk9z95arc12w-python3.13-click-option-group-0.5.10-dist \
  /nix/store/9f60vbrshh60irmmpha32wm3qy232nbn-python3.13-typed-settings-25.3.0-dist \
  /nix/store/yq7h2szvyj1ac9jagg4m5mvlba8i9yp6-route-detect-0.8.0-dist \
  /nix/store/rph3dm1fk1b7f8626dnz7gcrjjszvdal-makejinja-2.9.2 \
  /nix/store/kgb2hm519z99y7y44z676h1rc049nb8g-mpv-autosub-0-unstable-2021-06-29 \
  /nix/store/by49n114a3in91r4x69mfdw5cj0khrch-python3.13-subliminal-2.8.0-dist \
  /nix/store/i8jwjq3jdbyv6d7220xbb7zj6f0gwg45-python3.14-xnat-0.8.1 \
  /nix/store/zrckx41rx5613dbbic3ihllxlz0b2h82-python3.13-xnat-0.8.1 \
  /nix/store/c647qjh9sllgzr4avykg6xsck1gnl9s0-python3.14-cloudsplaining-0.9.1-dist \
  /nix/store/6ihb5hb0bc6r690c4d3gw47phniqyq8z-python3.13-xnat-0.8.1-dist \
  /nix/store/dkid6qdfl84v4vjazjkmsrbnwx22x7da-checkov-3.4.5 \
  /nix/store/qxrg6ag5l2pwp6qj6ka7ycj7k2ym4h8d-python3.13-subliminal-2.8.0 \
  /nix/store/5jn3ncz5mh88zykzs6liyacql8j95ihl-python3.14-subliminal-2.8.0-dist \
  /nix/store/77l3r1h2j8jds50cn7nqb2dha4nchsb2-python3.14-semgrep-1.180.0-dist \
  /nix/store/3zdgvj6mm0ggps48if62ic22xd9ji4v2-python3.13-cloudsplaining-0.9.1 \
  /nix/store/n501bnkwkpmfl6s5flixah1cgfhh4zwp-yaookctl-0-unstable-2026-10-08-dist \
  /nix/store/zwflcayx06ma1827icr2n02jcpfs8jnd-python3.14-click-option-group-0.5.10-dist \
  /nix/store/mjr5fggkgrmndiwdjzkvn8qci5lzm8sr-synadm-0.49.2-dist \
  /nix/store/wbrmmv63y9lcrklinkpfzff4khwnr79z-python3.14-click-option-group-0.5.10 \
  /nix/store/0ah23q4yqn3jfrjg12g8a0q2pi84ybhk-synadm-0.49.2 \
  /nix/store/q1rrqwxawkvisbkndq9g3xv0hjw3v6yj-python3.14-xnat-0.8.1-dist \
  /nix/store/b0mmnrd67fldjc0s33d0jszvdlp51ylb-python3.14-typed-settings-25.3.0 \
  /nix/store/mpiwi8jd5cad0kfn3jfka03k8xrskmn6-python3.13-click-option-group-0.5.10 \
  /nix/store/521yys36vfcfr95csxzhyiszq1x07516-flexget-3.22.10-dist \
  /nix/store/3cayq0ia46npk9c3d9a86c6m8ya1n48d-python3.13-cloudsplaining-0.9.1-dist \
  /nix/store/7g7imfzl7qg5zr9ma2iv4m418qpd9s2m-makejinja-2.9.2-dist \
  /nix/store/chmb6czaj4049cyzv6iypwk39p4nn15r-python3.14-semgrep-1.180.0 \
  /nix/store/3yd0iasl15rhyb7w1md0fmzfh20qp5vc-yaookctl-0-unstable-2026-10-08 \
  /nix/store/vmzbzi0k6ic1wrwxbvnqrjxgyywlh2dy-flexget-3.22.10 \
  /nix/store/d337sc7ivx0qyfrrq71bx33yg5v52v4c-route-detect-0.8.0 \
  /nix/store/msnz1ls11d92rg95172wmdp56q13r39k-python3.13-typed-settings-25.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5al5j04rrgw1w57skaxizr77b645gpq9-python3.14-cloudsplaining-0.9.1-dist \
  /nix/store/0x48jnrqxn5lw661391f7xz8yqzk71gx-synadm-0.49.2-dist \
  /nix/store/3p2bvii33wr9y186md03dah2gkr93srb-synadm-0.49.2 \
  /nix/store/0s75h6a4yl0nq6yz48p889pq0l96wxav-python3.13-cloudsplaining-0.9.1 \
  /nix/store/07smpn3yr0zl1wyyfhddxwkbn6s4mdfh-makejinja-2.9.2-dist \
  /nix/store/5lx14443pkkxnaz311jlkh1q39xbv6a8-python3.14-xnat-0.8.1-dist \
  /nix/store/z76jl27x0grbg1cm3pg1mnmspnz14sia-flexget-3.22.10 \
  /nix/store/r725z5p0vgzn6pxi329jjalxrhi2nlb2-route-detect-0.8.0-dist \
  /nix/store/2kmisnmyq8afmmv416b8aj0isaahr19g-yaookctl-0-unstable-2026-10-08-dist \
  /nix/store/n6xa2j3kwnfyhnnkb47ln7xjh93cg1ja-python3.13-xnat-0.8.1 \
  /nix/store/0lc1aydi860ffjfh6446cdk8cb4x6wzc-checkov-3.4.5 \
  /nix/store/havkcajfxgprfy4fz0k23iqjbjvb2ri6-python3.13-typed-settings-25.3.0-dist \
  /nix/store/n5s34mhzriszg3smnj3x97481kwqkdnp-python3.14-semgrep-1.180.0-dist \
  /nix/store/f5rpsf6f7x1qc562xn5hsih3dja6k76j-python3.13-click-option-group-0.5.10 \
  /nix/store/f1jmggh8cws2fjdlfphd6i8p8wflf9c9-python3.14-semgrep-1.180.0 \
  /nix/store/w68i2dw28phyznzj4cjkzabshbpmfq2y-python3.14-typed-settings-25.3.0-dist \
  /nix/store/wi7wsd5gg63km541sm2g9yhpzkr0q564-python3.13-subliminal-2.8.0-dist \
  /nix/store/p5gwrv1nwdqkzsw6dj9129v47x5pyjvk-python3.13-subliminal-2.8.0 \
  /nix/store/x99w75p3k6xdp5s84k5ixr4nz17l4r9x-checkov-3.4.5-dist \
  /nix/store/axmr7c0yln8likfpp4fkl4d1fppy0lw2-python3.14-xnat-0.8.1 \
  /nix/store/0s2r3hjjsb2n3yzfc10hjkf51rmr88hk-python3.13-click-option-group-0.5.10-dist \
  /nix/store/w59sk5kfzk9q4acqhgfpj2vdvdiq40fc-python3.14-typed-settings-25.3.0 \
  /nix/store/r2yr63933b3z9k8wx88a3p97g77l1xks-python3.14-cloudsplaining-0.9.1 \
  /nix/store/42pljpgglrwd58vhdwjjmskip1dmfbqk-makejinja-2.9.2 \
  /nix/store/5amrjks1l7mdj1hizjmsf7n9s0diyzv3-python3.13-typed-settings-25.3.0 \
  /nix/store/dj2dbajxw6lzka86ll7v0cm7scv65l2y-yaookctl-0-unstable-2026-10-08 \
  /nix/store/f06r65l1v7x7mql8f52xc8nvdxxcdb5w-python3.14-subliminal-2.8.0 \
  /nix/store/hi46hnn1xiz19vacrdv90rvkk85i3jlc-python3.14-click-option-group-0.5.10-dist \
  /nix/store/hwmd6vcxfly6jac2785v1adgx6b3c8af-flexget-3.22.10-dist \
  /nix/store/90z7hr1q79cn5gkja4dgyr7ya2cs7zx8-route-detect-0.8.0 \
  /nix/store/m1ni9pqmfb9z28cac9mq9jb5mcfj9jic-python3.13-xnat-0.8.1-dist \
  /nix/store/3iym82bzydcqnf2j38kvd2igsr6fi7xc-mpv-autosub-0-unstable-2021-06-29 \
  /nix/store/r1qj5vj5kmdi1q0jn8v3k31zgsc8cwx8-python3.14-click-option-group-0.5.10 \
  /nix/store/58h0p8ybn2scyfg426w6d7l6wpfsvmcx-python3.14-subliminal-2.8.0-dist \
  /nix/store/h2361hw247mpbqgd6i1gsskzkmfk8b9r-python3.13-cloudsplaining-0.9.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jlrc3d4grg58ip6hy288w5n6vaxca3zj-python3.13-subliminal-2.8.0 \
  /nix/store/imxah7z4pjqgkhsqpb9wad3n4gv2ngyw-python3.14-subliminal-2.8.0-dist \
  /nix/store/1pcm0qk6q3ys5jk9nqdj821796c1v5xk-python3.13-cloudsplaining-0.9.1-dist \
  /nix/store/miwymz19hyjp48vxi4h2j4pyiivn3kwc-python3.14-click-option-group-0.5.10-dist \
  /nix/store/98s7wc6sdi9xndwa1w4xg1xdzhi7zirc-yaookctl-0-unstable-2026-10-08-dist \
  /nix/store/67lf2n8qdkyd70rp194k2yki2npvy6iw-yaookctl-0-unstable-2026-10-08 \
  /nix/store/7va85m3ar1md0mfkja9crjpk7k74hqgg-python3.14-xnat-0.8.1 \
  /nix/store/bl1vnzwz6vc8f6s89vxnmn16j226k01q-route-detect-0.8.0-dist \
  /nix/store/4cc3q7wv6yaax8pg1q3lfimc74bzk526-makejinja-2.9.2 \
  /nix/store/w7n384zly0b2b21njaj260gr40ys05w9-synadm-0.49.2-dist \
  /nix/store/g9cb5dqm670ff4zwz97r6la9bxgfm38k-python3.14-typed-settings-25.3.0 \
  /nix/store/6rz3lkxlj2la60h51mb9x6fkw42p4nf3-checkov-3.4.5-dist \
  /nix/store/a3jqhsn9l9wxck9z8bj6kly6b330nk6h-python3.13-click-option-group-0.5.10-dist \
  /nix/store/xm31mz5gqmiaq0qrpzq5d0298m01yyrx-python3.13-typed-settings-25.3.0 \
  /nix/store/iyzwd256vcjrwghc7vvmdvrn6v2f5jpn-makejinja-2.9.2-dist \
  /nix/store/yidza3yv2fv2irvmvwfw6pdql2hmv41i-python3.14-typed-settings-25.3.0-dist \
  /nix/store/k880q0q2cpnkc1032fjnlff2hdzcyrg4-python3.13-xnat-0.8.1 \
  /nix/store/83wpsrqwwmm2jhbd0kb1qnl0ihg0h3sl-synadm-0.49.2 \
  /nix/store/2zzpkvl6bghacrq1xxwgzld1bw0d2ssl-flexget-3.22.10-dist \
  /nix/store/9g24yxn604nvpywgqjr1x2pqg6vv1ic5-python3.13-click-option-group-0.5.10 \
  /nix/store/zmq8rlpw0qy4rxqigc45fl82nh450jif-flexget-3.22.10 \
  /nix/store/86qmk4aymdbxs7p7qjr9gw402qmdzys3-python3.13-cloudsplaining-0.9.1 \
  /nix/store/zpi2zvf2nll4rnxdb3b07q3md3g9km7x-mpv-autosub-0-unstable-2021-06-29 \
  /nix/store/0jkdgy4q2l26m6vhhd7kwd6585s9x7ql-python3.14-xnat-0.8.1-dist \
  /nix/store/jk5iczq9di2gx2zvrqqphia9y5xnr9ap-python3.14-cloudsplaining-0.9.1-dist \
  /nix/store/c9pjggl5p8g7n0lmv3yrdx296ng0wmd7-python3.14-click-option-group-0.5.10 \
  /nix/store/kyjz3assnxi83v14k85nb95fbw7jcm6g-python3.14-cloudsplaining-0.9.1 \
  /nix/store/qiq6pi5nbf8fqjbs1fpzd5cdz2xh3lbs-python3.14-subliminal-2.8.0 \
  /nix/store/k3p6rafpzd8m94dpj088m4q23yakbfld-checkov-3.4.5 \
  /nix/store/vfqj4z9g47y7kc18gkjx6p6ws0nfb5lb-python3.14-semgrep-1.180.0 \
  /nix/store/0ksh8rcsayyh2m4lwkwrl111qp8k38c0-python3.13-typed-settings-25.3.0-dist \
  /nix/store/y4gdvfslkhly22i1510brpwc031y5k13-python3.13-subliminal-2.8.0-dist \
  /nix/store/4c18wn9a83k6ky8vpxkkwwzpzlcd9i27-python3.13-xnat-0.8.1-dist \
  /nix/store/aqvhlbqwgv5zg21i79gz4ya2wh9fmxyr-python3.14-semgrep-1.180.0-dist \
  /nix/store/ix7dslksbwdwbzrnhafqw200dl05aawi-route-detect-0.8.0
```
---
### `x86_64-linux`

  :x: 5 packages failed to build:

- openllm
- python313Packages.bentoml
- python314Packages.bentoml
- python314Packages.spsdk
- python313Packages.spsdk

  :white_check_mark: 18 packages built:

- makejinja
- flexget
- mpvScripts.autosub
- checkov
- python313Packages.click-option-group
- python313Packages.cloudsplaining
- python313Packages.typed-settings
- python313Packages.xnat
- python314Packages.click-option-group
- python314Packages.cloudsplaining
- python314Packages.subliminal
- python314Packages.typed-settings
- python314Packages.xnat
- python313Packages.subliminal
- synadm
- yaookctl
- route-detect
- semgrep

---
### `aarch64-linux`

  :x: 5 packages failed to build:

- openllm
- python313Packages.bentoml
- python313Packages.spsdk
- python314Packages.bentoml
- python314Packages.spsdk

  :white_check_mark: 18 packages built:

- makejinja
- checkov
- flexget
- mpvScripts.autosub
- python313Packages.click-option-group
- python313Packages.cloudsplaining
- python313Packages.typed-settings
- python313Packages.xnat
- python314Packages.click-option-group
- python314Packages.cloudsplaining
- python314Packages.subliminal
- python314Packages.typed-settings
- python314Packages.xnat
- route-detect
- synadm
- yaookctl
- semgrep
- python313Packages.subliminal

---
### `aarch64-darwin` (sandbox = true)

  :x: 5 packages failed to build:

- openllm
- python313Packages.bentoml
- python313Packages.spsdk
- python314Packages.bentoml
- python314Packages.spsdk

  :white_check_mark: 18 packages built:

- checkov
- flexget
- makejinja
- mpvScripts.autosub
- python313Packages.click-option-group
- python313Packages.cloudsplaining
- python313Packages.subliminal
- python313Packages.typed-settings
- python313Packages.xnat
- python314Packages.click-option-group
- python314Packages.cloudsplaining
- python314Packages.subliminal
- python314Packages.typed-settings
- python314Packages.xnat
- route-detect
- semgrep
- synadm
- yaookctl
