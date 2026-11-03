From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mailsuite: 2.3.2 -> 2.3.4
Date: Tue, 03 Nov 2026 11:11:12 +0000
Message-ID: <581104.c6602275744@nixpkgs.nixlore.dev>
In-Reply-To: <581104@nixpkgs.nixlore.dev>
References: <581104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581104#issuecomment-6602275744
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581104`
Commit: [`056ba1d2adb6b2ac487775539354c2709647f60c`](https://github.com/NixOS/nixpkgs/commit/056ba1d2adb6b2ac487775539354c2709647f60c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/056ba1d2adb6b2ac487775539354c2709647f60c..pull/581104/head))
Merge: [`cb0fadd727734f7bd35f661e2ba123f8ac72c89e`](https://github.com/NixOS/nixpkgs/commit/cb0fadd727734f7bd35f661e2ba123f8ac72c89e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41623696537/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pdbq2zvs9vjsx7ppmw2ix3l1lxmf2p0w-python3.14-parsedmarc-11.0.4 \
  /nix/store/7m798s3cy46759dkgdrnvx6hn6fyha6y-python3.13-parsedmarc-11.0.4-dashboard \
  /nix/store/x7wza26lwdy3imaghrs7ffzs7lhjcrgy-python3.14-mailsuite-2.3.4-dist \
  /nix/store/lzv0x2x0lp1msc6dv596hsz35dw0db32-python3.13-mailsuite-2.3.4 \
  /nix/store/5439cay807hd20hfzja4ah23hqisjr0f-python3.13-parsedmarc-11.0.4 \
  /nix/store/dhwyz1f3zz234782sz15mqgxbfvnhb9c-python3.13-mailsuite-2.3.4-dist \
  /nix/store/35zac0j3ga1hx3mx4rqir22igp8nq1fm-python3.14-parsedmarc-11.0.4-dist \
  /nix/store/59jn7w76qwpa0f60b6bc1h1jm93dw263-python3.14-parsedmarc-11.0.4 \
  /nix/store/hx1ddvg0jmyxhr7638m0d2jx6dh1ag6k-python3.14-parsedmarc-11.0.4-dist \
  /nix/store/ynqpvi2hcj7qv8qw9pirmyqwcs5bj12l-python3.13-parsedmarc-11.0.4-dist \
  /nix/store/qiwq2rbvb7kxiiias2pbj66ib21sh763-python3.14-parsedmarc-11.0.4-dashboard \
  /nix/store/mcy2dr3s621n7z4iri0fjdggk5b53j7v-python3.14-mailsuite-2.3.4 \
  /nix/store/5jw1l7za2b5nlksyi7dgv6rdbxi7p40z-python3.14-parsedmarc-11.0.4-dashboard
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5b7q7f3cswimc90qbxl5g7lkclm3hb74-python3.13-parsedmarc-11.0.4 \
  /nix/store/4xy36l55jyl6sv6whm093zr9xj407392-python3.13-parsedmarc-11.0.4-dist \
  /nix/store/cdwg3k38bi4d89zb7bbkkxbhfwpdr7zg-python3.14-mailsuite-2.3.4-dist \
  /nix/store/2yxfksrhkw0x83ni8fwp2mik87q9jflw-python3.14-parsedmarc-11.0.4-dashboard \
  /nix/store/4ybdnrps82vcl8d8c05nvaa78f4v388z-python3.14-parsedmarc-11.0.4-dist \
  /nix/store/a1gk84341db4cz972iz8shxq8gzjvd3g-python3.14-parsedmarc-11.0.4-dashboard \
  /nix/store/hgwbi3k728l34l0ssmvx4b2fp8rx314c-python3.14-parsedmarc-11.0.4 \
  /nix/store/i1cv229yr11y37xglqyhcf191624fspa-python3.14-parsedmarc-11.0.4-dist \
  /nix/store/mgi56m9my387hwm23vrkk58c4cnr92kj-python3.13-parsedmarc-11.0.4-dashboard \
  /nix/store/hmh6nwqia86nx07gk8z4pmkwv3wnzg4s-python3.14-mailsuite-2.3.4 \
  /nix/store/x4dznrrp3i92k7qryarqw86i9fsxxm8d-python3.14-parsedmarc-11.0.4 \
  /nix/store/c595n4sxw0fxsxfzh0n5fbk5jkjwqxgl-python3.13-mailsuite-2.3.4 \
  /nix/store/lgqw50ravbr7k5p4arhh3c8v33rc04k4-python3.13-mailsuite-2.3.4-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qijfm7fk27rckyxdzz0ff26a66pgnmd0-python3.14-parsedmarc-11.0.4 \
  /nix/store/r83qxv4qqygds2n7mqk698ml17dwg2g1-python3.13-parsedmarc-11.0.4-dashboard \
  /nix/store/pkhgl98n0fz7hyqjwcr9q6kf8lg6wn2z-python3.14-parsedmarc-11.0.4-dist \
  /nix/store/vwz10zr92ra9mdrshfdzk75r66xf8hj3-python3.14-parsedmarc-11.0.4 \
  /nix/store/4gvmhlkdlf70p4ii62vl6l7cyh4w755s-python3.13-parsedmarc-11.0.4-dist \
  /nix/store/hh16bvw28hy865h1na23dfdajy6cawwj-python3.14-mailsuite-2.3.4-dist \
  /nix/store/qa71xpnxqq7ik0d42am2bnvkf752aaaz-python3.13-mailsuite-2.3.4-dist \
  /nix/store/bmcpa0a9qz62qfiagxrhaq1gpch71npp-python3.14-parsedmarc-11.0.4-dist \
  /nix/store/ndrqq31q1xhhfr89yl91gvxg980hl80f-python3.13-parsedmarc-11.0.4 \
  /nix/store/bjdvyascdvn80p6kbjpqn37qx7njhsq4-python3.13-mailsuite-2.3.4 \
  /nix/store/3f2mkb72bw4w4cw9y7d3chb368k9dzs8-python3.14-mailsuite-2.3.4 \
  /nix/store/l8dfncll1xkip39xg0i9mkrcs2bjca2n-python3.14-parsedmarc-11.0.4-dashboard \
  /nix/store/vs2v69wmgnqkmkidr5ngs6h8p2bmzazn-python3.14-parsedmarc-11.0.4-dashboard
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.mailsuite
- python314Packages.mailsuite
- python313Packages.parsedmarc
- python314Packages.parsedmarc
- parsedmarc

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.mailsuite
- python314Packages.mailsuite
- parsedmarc
- python314Packages.parsedmarc
- python313Packages.parsedmarc

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 5 packages built:

- parsedmarc
- python313Packages.mailsuite
- python313Packages.parsedmarc
- python314Packages.mailsuite
- python314Packages.parsedmarc
