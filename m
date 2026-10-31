From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.qiskit: 2.5.2 -> 2.6.2
Date: Sat, 31 Oct 2026 02:13:06 +0000
Message-ID: <531567.c6537641559@nixpkgs.nixlore.dev>
In-Reply-To: <531567@nixpkgs.nixlore.dev>
References: <531567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531567#issuecomment-6537641559
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 531567`
Commit: [`ece923008fa95dfaa702758bf0b28ae10f3ef14a`](https://github.com/NixOS/nixpkgs/commit/ece923008fa95dfaa702758bf0b28ae10f3ef14a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ece923008fa95dfaa702758bf0b28ae10f3ef14a..pull/531567/head))
Merge: [`d43500cd1556100255efa47c94d7d722c17d9d06`](https://github.com/NixOS/nixpkgs/commit/d43500cd1556100255efa47c94d7d722c17d9d06)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41151979489/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7prx50k2g6a8nscj2l564g5ahbq3wg7z-python3.13-qiskit-aer-0.17.2 \
  /nix/store/bgrm04rgdap590v5fmxwasqh05w32m3m-python3.14-qiskit-nature-0.8-dist \
  /nix/store/k8ncgmpqsxgyh5zmsiga8j9am05cvx52-python3.13-qiskit-finance-0.4.1 \
  /nix/store/nvg8jpgispgy7rk61iimm8mvz58cifz8-python3.13-qiskit-algorithms-0.4.0-dist \
  /nix/store/1ac8l125b4zq2l0wapdafjjx67fms5fm-python3.14-qiskit-finance-0.4.1-dist \
  /nix/store/rrciwcb0qkyjzi5n51zj0a263yq1r0jg-python3.14-qiskit-optimization-0.7.0-dist \
  /nix/store/ypfj7ymmzmcff6mldxnagf8wb0g6ppwv-python3.13-qiskit-optimization-0.7.0-dist \
  /nix/store/vgcdd0djblx1rdq6v4cv0v4lw3ln53nw-python3.14-qiskit-optimization-0.7.0 \
  /nix/store/jaxszb5yqar61awdrfmjzb5scgzgrnqj-python3.14-qiskit-finance-0.4.1 \
  /nix/store/f2sybckqf9s6vvybgccs8ksli54mdjdz-python3.13-qiskit-aer-0.17.2-dist \
  /nix/store/7i7dndz98xsgc9qy20bfjm18xzks5906-python3.13-qiskit-2.6.1 \
  /nix/store/bpir6bi9zwkqcfy7v7b0idpw6dkc49l8-python3.14-qiskit-2.6.1 \
  /nix/store/lw932x9cg77s1hz5gl31hlyn4wr2j363-python3.14-qiskit-nature-0.8 \
  /nix/store/lhdbch2b9rl51jk2pflswf277ydy2dbz-python3.14-qiskit-algorithms-0.4.0 \
  /nix/store/5vg8p4pm53h39l7lx6ynx5vb3zcghl93-python3.14-qiskit-algorithms-0.4.0-dist \
  /nix/store/y899mc2ycbvab99yj5qpakbpnjgw3z17-python3.13-qiskit-finance-0.4.1-dist \
  /nix/store/p8y85hgpby94kl147hi3l4wnr0jss7vj-python3.13-qiskit-algorithms-0.4.0 \
  /nix/store/wfhv066qynmn4ly3vmcga6s2n1zvm4bn-python3.13-qiskit-nature-0.8-dist \
  /nix/store/zkskj7pl40ywgqdjgbh593pi0v9748sm-python3.13-qiskit-optimization-0.7.0 \
  /nix/store/5mmvc55d0k84d6d4g14gsx0dgszcpq9c-python3.14-qiskit-2.6.1-dist \
  /nix/store/aylny83q86viwvrk62aacfw976yly7dr-python3.14-qiskit-aer-0.17.2 \
  /nix/store/caqlfwb7sh01dzgih6gk23xrad8pqsaq-python3.14-qiskit-aer-0.17.2-dist \
  /nix/store/dzijgia1xwzfibl8zyqw7q38l9l53czg-python3.13-qiskit-nature-0.8 \
  /nix/store/39yvlmkbyqcsim9ycnbhzh8dn2zyc4dp-python3.13-qiskit-2.6.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pk1zdjy3nw7mff2b1kbciwblsvq7rcj4-python3.13-qiskit-nature-0.8 \
  /nix/store/40rszp9aagzy71wq79bz47m7pc1j76yj-python3.13-qiskit-algorithms-0.4.0 \
  /nix/store/r0m1488lnwssqag62sxyqcq6qdih9smq-python3.14-qiskit-finance-0.4.1-dist \
  /nix/store/16wim5yk7gixmr2ymckc0gr6q30q8749-python3.14-qiskit-2.6.1 \
  /nix/store/clcb59lr7zh3mvbs9djq94jsw8ffpz56-python3.14-qiskit-algorithms-0.4.0-dist \
  /nix/store/yrjasx2mkfh1zmh0k088vl8513nm08lw-python3.14-qiskit-aer-0.17.2 \
  /nix/store/869xh8wij7nnxyqjlyqks4gwkra9jg00-python3.14-qiskit-algorithms-0.4.0 \
  /nix/store/rlbrhfmxzx11g9i2954knx21wv0mgzja-python3.14-qiskit-optimization-0.7.0 \
  /nix/store/wzbhl580fxwcpwcmkwk6r0ksavim36gn-python3.14-qiskit-aer-0.17.2-dist \
  /nix/store/wxayww5vvqs3h5zs343hsnk3gxhaklv7-python3.13-qiskit-optimization-0.7.0 \
  /nix/store/94j4zpj252sif7009cb4a88zwmdbbn5r-python3.13-qiskit-finance-0.4.1 \
  /nix/store/0wj5ghz1xhyzj2nd5ir0psfl55i052dm-python3.13-qiskit-finance-0.4.1-dist \
  /nix/store/4p2a8ik61ykhd1jsp3xi4xv6xxr99hpc-python3.13-qiskit-algorithms-0.4.0-dist \
  /nix/store/gm9kxf5rdvybr8k62cpls8nlxdqdmkwq-python3.14-qiskit-finance-0.4.1 \
  /nix/store/k61150yzjlg35xpm366iysrik9c8kmf0-python3.13-qiskit-optimization-0.7.0-dist \
  /nix/store/f5x9rz8f8xsh1k08yp4g5vc12ssf5784-python3.14-qiskit-2.6.1-dist \
  /nix/store/00hbx06gci8hk27f65cdh0cv14c9li39-python3.13-qiskit-aer-0.17.2 \
  /nix/store/fd67037k3y1l0ww3c6cprmwdpwgymh69-python3.13-qiskit-2.6.1 \
  /nix/store/lqsb1a3clc63dhpdbkij7gpg8bfl7c8y-python3.13-qiskit-aer-0.17.2-dist \
  /nix/store/2kpnrgp2sfv50p3ks9mjxra94m9bw4dg-python3.14-qiskit-nature-0.8 \
  /nix/store/99x3j1jny29vqfam0pm9xrqcgx7giz43-python3.13-qiskit-2.6.1-dist \
  /nix/store/nsn26hh33y8ay0k5nr1zfgnfbb9528k1-python3.14-qiskit-nature-0.8-dist \
  /nix/store/hm42zr18z229z8rgv49s85iqxwx0l9l2-python3.13-qiskit-nature-0.8-dist \
  /nix/store/xp9y40ai7nbrx5gr04nfzab9k9j3k8ri-python3.14-qiskit-optimization-0.7.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lg51mhwrg8cchapwnjmzqqwfdr8s27wn-python3.13-qiskit-2.6.1 \
  /nix/store/1lg1qi9z03p496kiaaavax2mbk4jp7i8-python3.14-qiskit-algorithms-0.4.0-dist \
  /nix/store/0xwvj8ri8spc27l3qv34mxr0qlrhvq5f-python3.14-qiskit-2.6.1-dist \
  /nix/store/clvbkzbm65gz497pw916sbvad9cmgd0y-python3.14-qiskit-2.6.1 \
  /nix/store/m3rb82msmybxqv2f37r3c47qb9rn5ihd-python3.14-qiskit-algorithms-0.4.0 \
  /nix/store/pgdwz6lzzwv0rb6fc5af50i1iqjqvbml-python3.13-qiskit-algorithms-0.4.0 \
  /nix/store/kgs02pscp2d86pl4disyr8gwk0c83n0b-python3.13-qiskit-2.6.1-dist \
  /nix/store/xq84hz6z48p05fkjz8vwb9lf90rqhp6r-python3.13-qiskit-algorithms-0.4.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

- python313Packages.qiskit
- python313Packages.qiskit-algorithms
- python313Packages.qiskit-aer
- python313Packages.qiskit-nature
- python313Packages.qiskit-optimization
- python314Packages.qiskit
- python314Packages.qiskit-algorithms
- python314Packages.qiskit-aer
- python314Packages.qiskit-nature
- python314Packages.qiskit-optimization
- python313Packages.qiskit-finance
- python314Packages.qiskit-finance

---
### `aarch64-linux`

  :white_check_mark: 12 packages built:

- python313Packages.qiskit
- python313Packages.qiskit-algorithms
- python313Packages.qiskit-aer
- python313Packages.qiskit-optimization
- python313Packages.qiskit-nature
- python314Packages.qiskit
- python314Packages.qiskit-algorithms
- python314Packages.qiskit-aer
- python314Packages.qiskit-nature
- python314Packages.qiskit-optimization
- python314Packages.qiskit-finance
- python313Packages.qiskit-finance

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python313Packages.qiskit
- python313Packages.qiskit-algorithms
- python314Packages.qiskit
- python314Packages.qiskit-algorithms
