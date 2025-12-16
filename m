From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dbt-common: 1.28.0-unstable-2025-08-14 -> 1.36.0-unstable-2025-11-10; add updateScript
Date: Tue, 16 Dec 2025 23:21:01 +0000
Message-ID: <444827.c3662853846@nixpkgs.nixlore.dev>
In-Reply-To: <444827@nixpkgs.nixlore.dev>
References: <444827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444827#issuecomment-3662853846
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 444827`
Commit: [`b6244319e87bd90db3bff61bc7c7d57e1b2af127`](https://github.com/NixOS/nixpkgs/commit/b6244319e87bd90db3bff61bc7c7d57e1b2af127) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b6244319e87bd90db3bff61bc7c7d57e1b2af127..pull/444827/head))
Merge: [`4f49c0aa66989b8fb419d53fd9f903b7d82081f7`](https://github.com/NixOS/nixpkgs/commit/4f49c0aa66989b8fb419d53fd9f903b7d82081f7)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20285554393

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-444827-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/lfbgah0z2zrzi1m1jjnqvjlqdbg597i4-python3.13-dbt-core-1.10.15 \
  /nix/store/wlf3ifaih7x31kiys2xzmqialcybqqp4-python3.13-dbt-core-1.10.15-dist \
  /nix/store/ydcsxzyslj8ag0zsyr5x83k9wyd0hj7c-python3.12-dbt-adapters-1.16.7 \
  /nix/store/cl3chyfwsrrgwr0bb7937x9avb3j9ji1-python3.12-dbt-adapters-1.16.7-dist \
  /nix/store/v7j44f0v5s5gh68y84l69gqaniy4b7by-python3.12-dbt-bigquery-1.9.1 \
  /nix/store/gbcgj6dbhymmz826zbxsxdzychcczv97-python3.12-dbt-bigquery-1.9.1-dist \
  /nix/store/5zykq0y218i0a2mfm08wi3wqzqyk4nvi-python3.12-dbt-common-1.36.0-unstable-2025-11-10 \
  /nix/store/mhib4akqcv4bs2k98k7vnxjk7hf5pi81-python3.12-dbt-common-1.36.0-unstable-2025-11-10-dist \
  /nix/store/g8cn94kwb8m8qywr8rj3y8ilv6g1p297-python3.12-dbt-core-1.10.15 \
  /nix/store/h892bq5k4k5403layirddz2j0s5dcr09-python3.12-dbt-core-1.10.15-dist \
  /nix/store/2blvcayjgvmyf35jh7ybndd2c18b07dg-python3.12-dbt-postgres-1.9.0 \
  /nix/store/nk1pcjx5lcjjywrfypcwrr62h1d9z278-python3.12-dbt-postgres-1.9.0-dist \
  /nix/store/q58drmsaf0az26iys3drr5w2f0b4w973-python3.12-dbt-redshift-1.9.0 \
  /nix/store/5alkmnfcq82lkiqfxy3czhh0ig4i4ssy-python3.12-dbt-redshift-1.9.0-dist \
  /nix/store/91z8w25fc4w6bs0d2sfl7vb6dy4qfskm-python3.12-dbt-snowflake-1.10.2 \
  /nix/store/bwg594g17fppqrc9n5rnfibzbsgn3qp1-python3.12-dbt-snowflake-1.10.2-dist \
  /nix/store/56vf5v2byvbl3j3r1ym4x6yxrw0w4z1x-python3.13-dbt-adapters-1.16.7 \
  /nix/store/svjkg4l8670xs5vs5idp6g06ksy5yy01-python3.13-dbt-adapters-1.16.7-dist \
  /nix/store/r214bbap36rzakz108s6y2yk91jvwjy8-python3.13-dbt-bigquery-1.9.1 \
  /nix/store/9asfws1f3n8bk3yx4kjsncpzv9c7hfld-python3.13-dbt-bigquery-1.9.1-dist \
  /nix/store/hm2d54psryp3pjwgg8xzqci7k49nj2i4-python3.13-dbt-common-1.36.0-unstable-2025-11-10 \
  /nix/store/57qsp22na7r1675m9ailm0xli1nq1f36-python3.13-dbt-common-1.36.0-unstable-2025-11-10-dist \
  /nix/store/5qwhxjfwmdkzkbb34iinia53a69p05w0-python3.13-dbt-postgres-1.9.0 \
  /nix/store/n7fhf3hm20vadvbk6cm2c75qbyh2aihk-python3.13-dbt-postgres-1.9.0-dist \
  /nix/store/0dmglmfsqvxcnskax75hw60ampdghbdn-python3.13-dbt-redshift-1.9.0 \
  /nix/store/9hqrx4kwjv74kzpppgi2k45xyj3kqkad-python3.13-dbt-redshift-1.9.0-dist \
  /nix/store/fdk16yhi9rbygrh2blr7i9acgc925jwg-python3.13-dbt-snowflake-1.10.2 \
  /nix/store/izyak3mk2myvhr8h319g39yw0yicnsxr-python3.13-dbt-snowflake-1.10.2-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-444827-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/a5z5ig8ir16dkqvjzrc7272hb1f7pz7a-python3.13-dbt-core-1.10.15 \
  /nix/store/28qrrd2nd09bds2pqxxclcsxrsw4fp6d-python3.13-dbt-core-1.10.15-dist \
  /nix/store/96phbc22w7rp0qks7svf1ck927g3a5jk-python3.12-dbt-adapters-1.16.7 \
  /nix/store/395n77lnnnxn88w1mspnm2cb6cf8qp65-python3.12-dbt-adapters-1.16.7-dist \
  /nix/store/244c9w2fc668nywfw24i81kn6dkgmhgm-python3.12-dbt-bigquery-1.9.1 \
  /nix/store/qk8ds49spdr1jh3dnkf030m4vslg53lp-python3.12-dbt-bigquery-1.9.1-dist \
  /nix/store/5sla3n71nixcv39nymwl6ch74jhw73b2-python3.12-dbt-common-1.36.0-unstable-2025-11-10 \
  /nix/store/jdv0awsdyipxz254iys27qxb7ldh0h0d-python3.12-dbt-common-1.36.0-unstable-2025-11-10-dist \
  /nix/store/pmm1pwkkyl8wxv2nrddpra32y3qzyswh-python3.12-dbt-core-1.10.15 \
  /nix/store/qw2bd4w7d3qirr2k450mcsnnamm2r7h3-python3.12-dbt-core-1.10.15-dist \
  /nix/store/1mfczsxq9w2ir67si3n0c0vabmscld16-python3.12-dbt-postgres-1.9.0 \
  /nix/store/ilywy6i572nff9vf53zi24ilgcb7025g-python3.12-dbt-postgres-1.9.0-dist \
  /nix/store/n8x36x796mfzd6ix2j8pmdc10sh3aj5k-python3.12-dbt-redshift-1.9.0 \
  /nix/store/ynh89wxfm1q7bg2h5bbggsnx9zrrwlid-python3.12-dbt-redshift-1.9.0-dist \
  /nix/store/49j9izybq8av6ifgi3sjvz8ykffalavn-python3.12-dbt-snowflake-1.10.2 \
  /nix/store/k7prwg3xvgva5cpvkcqbcz0pj61wv8c9-python3.12-dbt-snowflake-1.10.2-dist \
  /nix/store/k84zdv305sjcv53z83l6l2hks9ca10dv-python3.13-dbt-adapters-1.16.7 \
  /nix/store/jw4kylby0ar3zq3v9gxiva3fx5c661wa-python3.13-dbt-adapters-1.16.7-dist \
  /nix/store/v9icysx83f8wzy6zvbx088vhd4q4kdw2-python3.13-dbt-bigquery-1.9.1 \
  /nix/store/25gydhbixcai97idrin803zxis0hn5hl-python3.13-dbt-bigquery-1.9.1-dist \
  /nix/store/ggii638n6d845yyza37qb83b3gzxcvi3-python3.13-dbt-common-1.36.0-unstable-2025-11-10 \
  /nix/store/sinr2c6f8c6vgnzjw0s9l9lxjv34vnr8-python3.13-dbt-common-1.36.0-unstable-2025-11-10-dist \
  /nix/store/asa2130n79bzyvk2dxgi1djc6g1l8q5f-python3.13-dbt-postgres-1.9.0 \
  /nix/store/4rn6sb5mj6fm4iivz9km6gsxl526pd34-python3.13-dbt-postgres-1.9.0-dist \
  /nix/store/mgksir6krz3gqg9hj1r0k6a62zhlmp12-python3.13-dbt-redshift-1.9.0 \
  /nix/store/yw723rmm870irvy9gas05c0868a4fysc-python3.13-dbt-redshift-1.9.0-dist \
  /nix/store/57ilyadjqgas2rinis2mrll96988vx69-python3.13-dbt-snowflake-1.10.2 \
  /nix/store/ws6x2q6nk0c3fp53islsgb8ah9kjk3zz-python3.13-dbt-snowflake-1.10.2-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-444827-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/3bgqvf61kyq60df5i07xyi5rmn80b3ib-python3.13-dbt-core-1.10.15 \
  /nix/store/n509yigj83lgmv7axmch2skmmi797ryf-python3.13-dbt-core-1.10.15-dist \
  /nix/store/msps6v5lmna5g2c3yfkf5fir1b7cpsp6-python3.12-dbt-adapters-1.16.7 \
  /nix/store/6q7spg2jc1qdl2vw3gadikd3638ya749-python3.12-dbt-adapters-1.16.7-dist \
  /nix/store/xzwqwj4nzxbs531nn8fdzp1cvz6h2jyi-python3.12-dbt-bigquery-1.9.1 \
  /nix/store/inl0j6rg5d2h3pw8h8ra62ka3nrkrwzx-python3.12-dbt-bigquery-1.9.1-dist \
  /nix/store/k9z7x79jgp0q3bhz2j742wbjd5vhzvbv-python3.12-dbt-common-1.36.0-unstable-2025-11-10 \
  /nix/store/273p9hnqxsaf8glzcsznc7bymigdvn7v-python3.12-dbt-common-1.36.0-unstable-2025-11-10-dist \
  /nix/store/0yba3r5kb21krja0dk0rcj9p09sksn59-python3.12-dbt-core-1.10.15 \
  /nix/store/iqlki3xdzc3zlwa6v8xn4b0kw95zz05x-python3.12-dbt-core-1.10.15-dist \
  /nix/store/52ff5pfdsvxpziv5vvhsy1x9d3wc23y8-python3.12-dbt-postgres-1.9.0 \
  /nix/store/nxxcsn8kams9rx9c8wclcpz1a29j50hn-python3.12-dbt-postgres-1.9.0-dist \
  /nix/store/xvvc1hv7j95xxg3cv1zqydc2dvyyn13n-python3.12-dbt-redshift-1.9.0 \
  /nix/store/0v6xxq42qxyav114ip5kybhalvg4zg51-python3.12-dbt-redshift-1.9.0-dist \
  /nix/store/j2jgz8y2fbjk1g5lmykshjsqypw60y8b-python3.12-dbt-snowflake-1.10.2 \
  /nix/store/35b3rp0bmraj61hlm0vj92c5rx9xwhdl-python3.12-dbt-snowflake-1.10.2-dist \
  /nix/store/9fdxb3bwb3fkf6rskp75wz0zys5pwyxm-python3.13-dbt-adapters-1.16.7 \
  /nix/store/494x8jyhwf45wm7cg905zymvscwm0g3i-python3.13-dbt-adapters-1.16.7-dist \
  /nix/store/a1dcx787wfxmf734pcglyf6qh6diya97-python3.13-dbt-bigquery-1.9.1 \
  /nix/store/9nm0ly7q2va1fh7rm9gfjc23xnihzdy2-python3.13-dbt-bigquery-1.9.1-dist \
  /nix/store/8jjgs1c4d9snlg6ikvy9v67jpayq88z8-python3.13-dbt-common-1.36.0-unstable-2025-11-10 \
  /nix/store/v9v94n8fv6d6nck2i4zlqd6f6y8v4djp-python3.13-dbt-common-1.36.0-unstable-2025-11-10-dist \
  /nix/store/j86bwpmm6x18nhvb1a82pgr7vp11kyjv-python3.13-dbt-postgres-1.9.0 \
  /nix/store/bl97n0d3gndiaxjlz7i9rd41wfkgdn75-python3.13-dbt-postgres-1.9.0-dist \
  /nix/store/57v7vsfq1bzzbw6fsc7kqf042ry3bh5l-python3.13-dbt-redshift-1.9.0 \
  /nix/store/8729n7rljc9zn8rmi1g201rc9hzmadlv-python3.13-dbt-redshift-1.9.0-dist \
  /nix/store/7gb82j5r7b51i3595n8klc82gvkf1ffc-python3.13-dbt-snowflake-1.10.2 \
  /nix/store/44vfhjsq8wmsa4phkj831wncbxp4ajdv-python3.13-dbt-snowflake-1.10.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-444827-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/2sp3411ysxh5v5r39di2n622ky57pihq-python3.13-dbt-core-1.10.15 \
  /nix/store/1hm02ai1rcg76nrz5i6pbf3ysa781fk3-python3.13-dbt-core-1.10.15-dist \
  /nix/store/mi0w6z94acnym8fr9yd5blfgvgjknx66-python3.12-dbt-adapters-1.16.7 \
  /nix/store/pi42hdhc6j306cjmfvpbdj615na6zxzm-python3.12-dbt-adapters-1.16.7-dist \
  /nix/store/1kg4q8492hlqxa0gg559jp4hgl02awba-python3.12-dbt-bigquery-1.9.1 \
  /nix/store/946jrwcwhn6djia6yb76zy70x19nhbzq-python3.12-dbt-bigquery-1.9.1-dist \
  /nix/store/yvcq568d9yiphzxr5v32br1mic7c6nxn-python3.12-dbt-common-1.36.0-unstable-2025-11-10 \
  /nix/store/bs8c783955a3jkznhzhrh6il1gvhpf44-python3.12-dbt-common-1.36.0-unstable-2025-11-10-dist \
  /nix/store/c7bgpmkz47i6jxsm5dgbjbiqg8ah7853-python3.12-dbt-core-1.10.15 \
  /nix/store/a7s5z9qppy48kzcpvv4d9pa0mhmpnfjc-python3.12-dbt-core-1.10.15-dist \
  /nix/store/vlhq65v80js5cflhnmjnyggmbchxy9h7-python3.12-dbt-postgres-1.9.0 \
  /nix/store/zgzwxz7pbhcrj4977nalx27x5fd1qm5w-python3.12-dbt-postgres-1.9.0-dist \
  /nix/store/cq3idzirr55xw6i4gsy4mn4sni1gf4b1-python3.12-dbt-redshift-1.9.0 \
  /nix/store/qh2sfcdq8rjd96pl0d4n5iwiaqjznv39-python3.12-dbt-redshift-1.9.0-dist \
  /nix/store/v73hmmxqsxah7cg67v88vq9crphj9bdw-python3.12-dbt-snowflake-1.10.2 \
  /nix/store/85rprpkc4gvdhs7m3ynl3klnh54q1hf5-python3.12-dbt-snowflake-1.10.2-dist \
  /nix/store/pmm3xc5x8hcfl8n5f6y4advxnsvbhyy7-python3.13-dbt-adapters-1.16.7 \
  /nix/store/vysbvnp07bb30fxz1fhhyb5ggyw22ij0-python3.13-dbt-adapters-1.16.7-dist \
  /nix/store/z0a3pdaz4dhiy7xp807qwcpjs67m9ymw-python3.13-dbt-bigquery-1.9.1 \
  /nix/store/hwz4l9zfs6j97v0dw5i67a1xhpy45i6s-python3.13-dbt-bigquery-1.9.1-dist \
  /nix/store/lk6ph13jlarr121l06nkvfvkxmn31xzq-python3.13-dbt-common-1.36.0-unstable-2025-11-10 \
  /nix/store/999x78byfr870nyb15zq3qhhn36par00-python3.13-dbt-common-1.36.0-unstable-2025-11-10-dist \
  /nix/store/yh0fjdmlan9yny4mxnaqcnqvw5ndbwpf-python3.13-dbt-postgres-1.9.0 \
  /nix/store/yh6m9v2jm431qwrfyfkj3mi0gj17zqqx-python3.13-dbt-postgres-1.9.0-dist \
  /nix/store/xzfkh6y9hzrx2zx4d4bxxnh84sk4nbx0-python3.13-dbt-redshift-1.9.0 \
  /nix/store/r5qf8ksdx0an7zp8m74dpdnfgwns7l9m-python3.13-dbt-redshift-1.9.0-dist \
  /nix/store/vqrvn4j866acj7skdhpjk4d22paw8frw-python3.13-dbt-snowflake-1.10.2 \
  /nix/store/wj16js39h79h3qr84yxgm8q9a2vxh4jh-python3.13-dbt-snowflake-1.10.2-dist
```
---
### `x86_64-linux`

  :white_check_mark: 28 packages built:

- dbt (python313Packages.dbt-core)
- dbt.dist (python313Packages.dbt-core.dist)
- python312Packages.dbt-adapters
- python312Packages.dbt-adapters.dist
- python312Packages.dbt-bigquery
- python312Packages.dbt-bigquery.dist
- python312Packages.dbt-common
- python312Packages.dbt-common.dist
- python312Packages.dbt-core
- python312Packages.dbt-core.dist
- python312Packages.dbt-postgres
- python312Packages.dbt-postgres.dist
- python312Packages.dbt-redshift
- python312Packages.dbt-redshift.dist
- python312Packages.dbt-snowflake
- python312Packages.dbt-snowflake.dist
- python313Packages.dbt-adapters
- python313Packages.dbt-adapters.dist
- python313Packages.dbt-bigquery
- python313Packages.dbt-bigquery.dist
- python313Packages.dbt-common
- python313Packages.dbt-common.dist
- python313Packages.dbt-postgres
- python313Packages.dbt-postgres.dist
- python313Packages.dbt-redshift
- python313Packages.dbt-redshift.dist
- python313Packages.dbt-snowflake
- python313Packages.dbt-snowflake.dist

---
### `aarch64-linux`

  :white_check_mark: 28 packages built:

- dbt (python313Packages.dbt-core)
- dbt.dist (python313Packages.dbt-core.dist)
- python312Packages.dbt-adapters
- python312Packages.dbt-adapters.dist
- python312Packages.dbt-bigquery
- python312Packages.dbt-bigquery.dist
- python312Packages.dbt-common
- python312Packages.dbt-common.dist
- python312Packages.dbt-core
- python312Packages.dbt-core.dist
- python312Packages.dbt-postgres
- python312Packages.dbt-postgres.dist
- python312Packages.dbt-redshift
- python312Packages.dbt-redshift.dist
- python312Packages.dbt-snowflake
- python312Packages.dbt-snowflake.dist
- python313Packages.dbt-adapters
- python313Packages.dbt-adapters.dist
- python313Packages.dbt-bigquery
- python313Packages.dbt-bigquery.dist
- python313Packages.dbt-common
- python313Packages.dbt-common.dist
- python313Packages.dbt-postgres
- python313Packages.dbt-postgres.dist
- python313Packages.dbt-redshift
- python313Packages.dbt-redshift.dist
- python313Packages.dbt-snowflake
- python313Packages.dbt-snowflake.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 28 packages built:

- dbt (python313Packages.dbt-core)
- dbt.dist (python313Packages.dbt-core.dist)
- python312Packages.dbt-adapters
- python312Packages.dbt-adapters.dist
- python312Packages.dbt-bigquery
- python312Packages.dbt-bigquery.dist
- python312Packages.dbt-common
- python312Packages.dbt-common.dist
- python312Packages.dbt-core
- python312Packages.dbt-core.dist
- python312Packages.dbt-postgres
- python312Packages.dbt-postgres.dist
- python312Packages.dbt-redshift
- python312Packages.dbt-redshift.dist
- python312Packages.dbt-snowflake
- python312Packages.dbt-snowflake.dist
- python313Packages.dbt-adapters
- python313Packages.dbt-adapters.dist
- python313Packages.dbt-bigquery
- python313Packages.dbt-bigquery.dist
- python313Packages.dbt-common
- python313Packages.dbt-common.dist
- python313Packages.dbt-postgres
- python313Packages.dbt-postgres.dist
- python313Packages.dbt-redshift
- python313Packages.dbt-redshift.dist
- python313Packages.dbt-snowflake
- python313Packages.dbt-snowflake.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 28 packages built:

- dbt (python313Packages.dbt-core)
- dbt.dist (python313Packages.dbt-core.dist)
- python312Packages.dbt-adapters
- python312Packages.dbt-adapters.dist
- python312Packages.dbt-bigquery
- python312Packages.dbt-bigquery.dist
- python312Packages.dbt-common
- python312Packages.dbt-common.dist
- python312Packages.dbt-core
- python312Packages.dbt-core.dist
- python312Packages.dbt-postgres
- python312Packages.dbt-postgres.dist
- python312Packages.dbt-redshift
- python312Packages.dbt-redshift.dist
- python312Packages.dbt-snowflake
- python312Packages.dbt-snowflake.dist
- python313Packages.dbt-adapters
- python313Packages.dbt-adapters.dist
- python313Packages.dbt-bigquery
- python313Packages.dbt-bigquery.dist
- python313Packages.dbt-common
- python313Packages.dbt-common.dist
- python313Packages.dbt-postgres
- python313Packages.dbt-postgres.dist
- python313Packages.dbt-redshift
- python313Packages.dbt-redshift.dist
- python313Packages.dbt-snowflake
- python313Packages.dbt-snowflake.dist
