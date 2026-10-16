From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] chafa: add libwebp to buildInputs
Date: Fri, 16 Oct 2026 05:54:03 +0000
Message-ID: <574703.c6209084036@nixpkgs.nixlore.dev>
In-Reply-To: <574703@nixpkgs.nixlore.dev>
References: <574703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574703#issuecomment-6209084036
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 574703`
Commit: [`24273d757e2ed22809962b49e490a484292ff85d`](https://github.com/NixOS/nixpkgs/commit/24273d757e2ed22809962b49e490a484292ff85d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/24273d757e2ed22809962b49e490a484292ff85d..pull/574703/head))
Merge: [`e47b7c9757718729df1c7b34f29d36884d699813`](https://github.com/NixOS/nixpkgs/commit/e47b7c9757718729df1c7b34f29d36884d699813)

Triggered by @Prince213 (25235514)
Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/38854485025/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://prince213.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    prince213.cachix.org-1:/IaNJqdZLM9GDpvGnsTAu2t+I9jbKzM5ZElQUz+9JXw=
  ' \
  /nix/store/7vnc6l0ra2c80hgbsprmq8gq9xfvlh0n-gophertube-2.8.0 \
  /nix/store/q4ha6qizmvf30n0spn833zcddgyaap4a-fastfetch-2.63.1 \
  /nix/store/xfzszlws8ik7kbhaynbpp19h9qwb8dhc-ctpv-1.1 \
  /nix/store/lsyfgjm897klydnlbm7947vwixjwx539-chafa-1.18.2-bin \
  /nix/store/pqmcgpi9capd2r21j57az4v1dqgmap8x-chafa-1.18.2-dev \
  /nix/store/mh8hmg4pygk1dvbsg4ycr93jzgm9v78j-chafa-1.18.2 \
  /nix/store/7g8hpf1k6s4gfpx13ls9ph43j3rwymlq-fastfetch-2.63.1-man \
  /nix/store/cwk0ggrlbgk1a4lp4nbs708fan6p3iwn-chafa-1.18.2-man \
  /nix/store/mpv67g3la7sfcnr209i62rfsxi1wy573-ytfzf-2.6.2 \
  /nix/store/7x9gdjc97h8ipz6vz2cnh41ymz3j353x-ueberzugpp-2.9.10 \
  /nix/store/v86yqz9vyl1rkz08rmhr1r9gs20wzqjl-fzf-preview-0-unstable-2026-02-22 \
  /nix/store/jgzk4rxcjgrsgw08kssh54kdxmv0p00c-kew-4.0.0 \
  /nix/store/01zhcjwdh1rqamsf7y5giawbyqnsxqk9-yazi-26.5.6 \
  /nix/store/a87891x37rx6axlfnrbvlsrbv1rydzal-mdfried-0.22.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://prince213.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    prince213.cachix.org-1:/IaNJqdZLM9GDpvGnsTAu2t+I9jbKzM5ZElQUz+9JXw=
  ' \
  /nix/store/gp7ba7fg8bamr51z5d7znbyj6qprqhl7-chafa-1.18.2-bin \
  /nix/store/0awdpflrdp0z87ipr6hia8w8jr17wgch-chafa-1.18.2 \
  /nix/store/mr2yrpda7d0ag6yd5w8yzpfxh2dh6lsp-fzf-preview-0-unstable-2026-02-22 \
  /nix/store/jaklp1bc2dki33rvjfhi1k6da9pg5cbr-chafa-1.18.2-dev \
  /nix/store/d2pqmnm4q28h91hmffxm868142bmgzlk-mdfried-0.22.4 \
  /nix/store/7wqzb27nd1617iq2r2nh8inj54by4bdp-ytfzf-2.6.2 \
  /nix/store/6q9nj47aas86ikwbgbf734x0hyfj0hnj-fastfetch-2.63.1-man \
  /nix/store/j9d8ckjpd1xx7im0h0lkiqlpqwwgw7g4-ueberzugpp-2.9.10 \
  /nix/store/8hsm8ckhhc8ka819gzrgah2w4x3vjrpm-gophertube-2.8.0 \
  /nix/store/1h0dnxmp4ky3g2wsj89fr9zf640zhifw-kew-4.0.0 \
  /nix/store/6abqq1yzdi6k8cprlhsh0dapqpl90ana-yazi-26.5.6 \
  /nix/store/3sw9qdqxmqzz83fx76rqlcdk0mi26xzw-fastfetch-2.63.1 \
  /nix/store/w61w3qnwqs98wykjhcvgm9qw39rzc0zl-chafa-1.18.2-man \
  /nix/store/sz1j3kqj19w4qcdh9mkgmcs182x5wyfq-ctpv-1.1
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://prince213.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    prince213.cachix.org-1:/IaNJqdZLM9GDpvGnsTAu2t+I9jbKzM5ZElQUz+9JXw=
  ' \
  /nix/store/254y95jzw57l60hh02nikyrjp5qvkkpf-chafa-1.18.2-dev \
  /nix/store/ihyfazqd86v6i189msgxz719l62avyiv-gophertube-2.8.0 \
  /nix/store/qfjpcflskb9wrrzrl3czvacyxli5fmg2-fastfetch-2.63.1-man \
  /nix/store/0mq2f2gq5slw7l8a3q9bjpfki6xh3lcw-ueberzugpp-2.9.10 \
  /nix/store/lfxrhnj73nd0vpmyhm1l1r97zjlrqd54-ytfzf-2.6.2 \
  /nix/store/b4z24cks87znn1m0ad5r2xzjlnqpc11a-chafa-1.18.2 \
  /nix/store/9lz2wbffq6h2ng5l5zaz7qg3q9rfzzwp-kew-4.0.0 \
  /nix/store/c22mvlvrd7q5gp1rxgs4gpaa6cgg8jbb-chafa-1.18.2-man \
  /nix/store/mq0kjal67jkc4gg94hbqax5grfrmf9a8-chafa-1.18.2-bin \
  /nix/store/2l97nrk2qwl21lr7qiwwkfnx5hbj1xhh-yazi-26.5.6 \
  /nix/store/mwm16sklx7r084haync7mw1w705yxpfx-fzf-preview-0-unstable-2026-02-22 \
  /nix/store/mdqkli3ap8x5ppdp4h9d0hf42f12qdlk-fastfetch-2.63.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://prince213.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    prince213.cachix.org-1:/IaNJqdZLM9GDpvGnsTAu2t+I9jbKzM5ZElQUz+9JXw=
  ' \
  /nix/store/wbvmmph4z9jg4a6p64lr2zjln7bkl9dg-chafa-1.18.2-dev \
  /nix/store/iv1iv107ld1fyj91q078bm5lad3v87fp-fzf-preview-0-unstable-2026-02-22 \
  /nix/store/p42r66dp4szbrlwn6dfrydvpaidzj3rh-kew-4.0.0 \
  /nix/store/vg8xiry24f7q9jk9n7fyqdyj5p5bm5ga-fastfetch-2.63.1-man \
  /nix/store/h1y9n1i8f913a19mshcbrx3ackqrr6ll-ytfzf-2.6.2 \
  /nix/store/grjjcq4b4ax0f0w2qsj7c8xpmhhb4bfd-chafa-1.18.2-bin \
  /nix/store/qx2hig9k5hdyigx5901ikn4vs46sdjqz-ueberzugpp-2.9.10 \
  /nix/store/sbki7kmd8l6jkg0mm7d3xffnflrmvbq5-chafa-1.18.2-man \
  /nix/store/xb35fwj212c0jfrw0397qmmbkclzsw43-chafa-1.18.2 \
  /nix/store/67wbzk1ywynfsnw1pq1yw6lb1f0xjfq2-fastfetch-2.63.1 \
  /nix/store/yxlwihvfxqhpscmcmri5iq645m5w5571-gophertube-2.8.0 \
  /nix/store/2fdm3rd96dj4s9v3qapgd10mlw6sq8m0-mdfried-0.22.4 \
  /nix/store/fnwwnh5g78p9vkcixa0b4ajwc9l99l6r-yazi-26.5.6
```
---
### `x86_64-linux`
:white_check_mark: 10 packages built:

- chafa
- fastfetch
- fzf-preview
- kew
- mdfried
- ctpv
- yazi
- ueberzugpp
- gophertube
- ytfzf

---
### `aarch64-linux`
:white_check_mark: 10 packages built:

- chafa
- fastfetch
- fzf-preview
- kew
- mdfried
- ctpv
- yazi
- ueberzugpp
- gophertube
- ytfzf

---
### `x86_64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- mdfried
:white_check_mark: 8 packages built:

- chafa
- fastfetch
- fzf-preview
- gophertube
- kew
- ueberzugpp
- yazi
- ytfzf

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 9 packages built:

- chafa
- fastfetch
- fzf-preview
- gophertube
- kew
- mdfried
- ueberzugpp
- yazi
- ytfzf
