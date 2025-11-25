From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] quictls: remove; nginx/angie: remove quic flavors; haproxy: migrate to openssl
Date: Tue, 25 Nov 2025 02:29:12 +0000
Message-ID: <464333.c3573537696@nixpkgs.nixlore.dev>
In-Reply-To: <464333@nixpkgs.nixlore.dev>
References: <464333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464333#issuecomment-3573537696
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 464333`
Commit: [`5f63a759fa4112b15281823fb4d8b6305c7601e2`](https://github.com/NixOS/nixpkgs/commit/5f63a759fa4112b15281823fb4d8b6305c7601e2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5f63a759fa4112b15281823fb4d8b6305c7601e2..pull/464333/head))
Merge: [`4c81a3165c643810edecda0f1800051b41f18f4d`](https://github.com/NixOS/nixpkgs/commit/4c81a3165c643810edecda0f1800051b41f18f4d)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19655563926

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464333-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/4s2xxv6vc2jbh62p6b13a5lj89cpg95p-angie-1.10.2 \
  /nix/store/438vf72j0rwnjp70c42iyk7ql3pb1vm1-angie-1.10.2-doc \
  /nix/store/7yyql54qrir44r3yfwy1qzbpyp48h8ai-devpi-client-7.2.0 \
  /nix/store/hydfyr36wfmsn861q2fq3x4487qljaf9-devpi-client-7.2.0-dist \
  /nix/store/zng4n45kmvh4xhad48sd08ahkd9bnvdi-devpi-server-6.15.0 \
  /nix/store/528v3xy795yg67hbjrsv8liwlaxn65n4-devpi-server-6.15.0-dist \
  /nix/store/9841jzq284zkkzby3dq58jvh6x0210kv-haproxy-3.2.9 \
  /nix/store/1lzahhm6ih34q8lyhg7hs4isdnqldks2-nginx-1.28.0 \
  /nix/store/3vpk2q51l0kbx3p97srv6qqyj7py2dwc-nginx-1.28.0-doc \
  /nix/store/ffvsxk54ir2nzp6fn8yb2clsgz46vzyn-nginx-1.29.2 \
  /nix/store/zmkv23hbl651gjac9rljmvvv1gnkn071-nginx-1.29.2-doc \
  /nix/store/apw9v2666cbzz1hf2ivhzv7c1zi3bgyy-nginx-1.28.0 \
  /nix/store/kcv65mrgxiv221824gdfr1bzp6ywxns2-nginx-1.28.0-doc \
  /nix/store/63lpv8fvi46fs7rdvk3rrd9q736aifyn-openresty-1.27.1.2 \
  /nix/store/q3yd77y0q7w2rpj3vha8ghgp3dwql3w6-openresty-1.27.1.2-doc \
  /nix/store/3jh6sx9a79yj1xq0h64yq26gp8hfzjm5-python3.13-devpi-ldap-2.1.1-unstable-2023-11-28 \
  /nix/store/nhdz7cj3dinczcxy33mki6mgz78v5j49-python3.13-devpi-ldap-2.1.1-unstable-2023-11-28-dist \
  /nix/store/waxswyyljj4w7sh9ml42p29adwb9433s-vm-test-run-testers-lychee-link-check-run
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464333-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/zvh3bxyajf7kj3lspwfx9gd2ym41xiam-angie-1.10.2 \
  /nix/store/p3hfas3sc4y0pkx6wx2spgas4a7nvx74-angie-1.10.2-doc \
  /nix/store/gwi1rg6ynfpi0l24qgcgrnzspia9vahn-devpi-client-7.2.0 \
  /nix/store/m6r11z9zqn5c8xz62h3mzfng3fvnnhka-devpi-client-7.2.0-dist \
  /nix/store/mz5wb7dc55agabvx2rrb262wcc1hx226-devpi-server-6.15.0 \
  /nix/store/79n7r95lg6dg9d4xslhm1pzg78sy4imr-devpi-server-6.15.0-dist \
  /nix/store/hh1z90c6chnhkii0h7hx121ndzzgyv90-haproxy-3.2.9 \
  /nix/store/2jiz5y56ws5yjw2prdpaias0gqvjvc14-nginx-1.28.0 \
  /nix/store/vx19wlrz650w2kv17nw1sy9kxl03d2l0-nginx-1.28.0-doc \
  /nix/store/h0shaplgvw16irraczc4q5qz3s6l231c-nginx-1.29.2 \
  /nix/store/cby7f93329l502wrplhxwic5ybgs4hcn-nginx-1.29.2-doc \
  /nix/store/75z8hmcfd686s2y9xy2whhjjyszpdrf2-nginx-1.28.0 \
  /nix/store/84f3aqz54xk3ccj94b04fixk2rys2v2g-nginx-1.28.0-doc \
  /nix/store/axx77xb65907r30kva4mi98fqrrcih66-openresty-1.27.1.2 \
  /nix/store/52xyn9cfxrnisf35ss8x0pcga5qik23d-openresty-1.27.1.2-doc \
  /nix/store/82yh4wcpfhh17dl8xsirh0zmqfjdy6a9-python3.13-devpi-ldap-2.1.1-unstable-2023-11-28 \
  /nix/store/w08jl3xkqx35l87zs33nn9aznjnl9alw-python3.13-devpi-ldap-2.1.1-unstable-2023-11-28-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-464333-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/d1gy2kf5hrpx0pjhj5mvqvv83pnmpx61-angie-1.10.2 \
  /nix/store/rfkffscqb0zvfswvj2p3711mc27sbhlw-angie-1.10.2-doc \
  /nix/store/9nijdywjj52mhv49j6gcfr9gsn65y1hq-devpi-client-7.2.0 \
  /nix/store/4yqamflw4v7120cnkpjarisrs3agi9c6-devpi-client-7.2.0-dist \
  /nix/store/6cdp33xaknkjjkm0mpi46prhf4cqf7zr-devpi-server-6.15.0 \
  /nix/store/84nq0167ip5hbsm4fcs7yhy82s28fffc-devpi-server-6.15.0-dist \
  /nix/store/byb2lmn2i894lckkhdlvzyn3y9ykmi2d-haproxy-3.2.9 \
  /nix/store/1wkl1sbrmv7gjhlxkzlfqbyldyn2mpis-nginx-1.28.0 \
  /nix/store/xgixnsny2pasa9f3wyq2ip97zsbibd8d-nginx-1.28.0-doc \
  /nix/store/x990q1izrsgqr26mhbmhyyzr5vzr77f8-nginx-1.29.2 \
  /nix/store/hh67n6wzlslaca41qjjhcagzq1sy4whw-nginx-1.29.2-doc \
  /nix/store/nyfhxv7vlh5q6z0qywkn8a5dynjxaqcz-nginx-1.28.0 \
  /nix/store/sxg1aw6qg9snzncrz4ssc473m7nhcx0r-nginx-1.28.0-doc \
  /nix/store/pvq7svqw6awmr5x9fjjbcwmvic8d0lfn-openresty-1.27.1.2 \
  /nix/store/r8wwkh4vcdwkzan4hd2rxi84n7jz4rxq-openresty-1.27.1.2-doc \
  /nix/store/w0zhcyarj3l1da2w58msv4rradxz2agp-python3.13-devpi-ldap-2.1.1-unstable-2023-11-28 \
  /nix/store/f663403r3f078kz8aaa3jzvvnrn5a8i1-python3.13-devpi-ldap-2.1.1-unstable-2023-11-28-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-464333-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/qvaxj1dlmny1wjd314yq3xahg45syklb-angie-1.10.2 \
  /nix/store/8m7x5chxp608fvhh2wf5mi8vdk1db4yi-angie-1.10.2-doc \
  /nix/store/78k59sjazxxf9lwqh3y96702jkgc3w3c-devpi-client-7.2.0 \
  /nix/store/0gjs5zyx670ir3sw8yhmgkj2dypa65d4-devpi-client-7.2.0-dist \
  /nix/store/lk3xh1qnhj63gm8s8vjk99k8mzv9i1vl-devpi-server-6.15.0 \
  /nix/store/2jrqjfvvaqb9nv50nydzqqxx5j07nz3a-devpi-server-6.15.0-dist \
  /nix/store/9n679hr04dcjr0p22808nc272wz23jkm-haproxy-3.2.9 \
  /nix/store/jxksdyl2hkx7pah2zbrrpdhp7fl7rvx7-nginx-1.28.0 \
  /nix/store/gb9zyx32b5y75pr009xi1wb8i2zx23zm-nginx-1.28.0-doc \
  /nix/store/3m2y5kqiskhlwssbvwjcid8aq32kba37-nginx-1.29.2 \
  /nix/store/l66bpfkxvd6rjrm6i5fffam3kbzd2f8f-nginx-1.29.2-doc \
  /nix/store/fgn8v9b02irdd0gmj9rdmwca03z6wwwk-nginx-1.28.0 \
  /nix/store/cy5mddlhhv4dfqraqgmcclqs7jspqf50-nginx-1.28.0-doc \
  /nix/store/l98zsrgr0a6kfsm58ahr7zcf5fvd2i6y-openresty-1.27.1.2 \
  /nix/store/24rvmz5gl6x1m2f7h3l32vy9nalrjg7r-openresty-1.27.1.2-doc \
  /nix/store/hgx2mk9i41spgpxzan40qsh9vmd6gxwh-python3.13-devpi-ldap-2.1.1-unstable-2023-11-28 \
  /nix/store/8v367nr3vfgvc0l029j2s21g91xm5yhl-python3.13-devpi-ldap-2.1.1-unstable-2023-11-28-dist
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 18 packages built:

- angie
- angie.doc
- devpi-client
- devpi-client.dist
- devpi-server
- devpi-server.dist
- haproxy
- nginx (nginxStable)
- nginx.doc (nginxStable.doc)
- nginxMainline
- nginxMainline.doc
- nginxShibboleth
- nginxShibboleth.doc
- openresty
- openresty.doc
- python313Packages.devpi-ldap
- python313Packages.devpi-ldap.dist
- tests.testers.lycheeLinkCheck.network

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- tests.testers.lycheeLinkCheck.network

  :white_check_mark: 17 packages built:

- angie
- angie.doc
- devpi-client
- devpi-client.dist
- devpi-server
- devpi-server.dist
- haproxy
- nginx (nginxStable)
- nginx.doc (nginxStable.doc)
- nginxMainline
- nginxMainline.doc
- nginxShibboleth
- nginxShibboleth.doc
- openresty
- openresty.doc
- python313Packages.devpi-ldap
- python313Packages.devpi-ldap.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 17 packages built:

- angie
- angie.doc
- devpi-client
- devpi-client.dist
- devpi-server
- devpi-server.dist
- haproxy
- nginx (nginxStable)
- nginx.doc (nginxStable.doc)
- nginxMainline
- nginxMainline.doc
- nginxShibboleth
- nginxShibboleth.doc
- openresty
- openresty.doc
- python313Packages.devpi-ldap
- python313Packages.devpi-ldap.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 17 packages built:

- angie
- angie.doc
- devpi-client
- devpi-client.dist
- devpi-server
- devpi-server.dist
- haproxy
- nginx (nginxStable)
- nginx.doc (nginxStable.doc)
- nginxMainline
- nginxMainline.doc
- nginxShibboleth
- nginxShibboleth.doc
- openresty
- openresty.doc
- python313Packages.devpi-ldap
- python313Packages.devpi-ldap.dist
