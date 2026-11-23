From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numkong: fix build on aarch64-linux
Date: Mon, 23 Nov 2026 22:29:37 +0000
Message-ID: <592155.c7115822911@nixpkgs.nixlore.dev>
In-Reply-To: <592155@nixpkgs.nixlore.dev>
References: <592155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592155#issuecomment-7115822911
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`624a2c3`](https://github.com/Defelo/nixpkgs-review-gha/commit/624a2c3d2cfeaf2d4263ff894a3558f5bab91778))

Command: `nixpkgs-review pr 592155`
Commit: [`114d16b7f3a162bf2d5cb3355f66c4fd10741ddb`](https://github.com/NixOS/nixpkgs/commit/114d16b7f3a162bf2d5cb3355f66c4fd10741ddb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/114d16b7f3a162bf2d5cb3355f66c4fd10741ddb..pull/592155/head))
Merge: [`d48e7296559f5b6914cd2b40bbb46fe87ef8ebb6`](https://github.com/NixOS/nixpkgs/commit/d48e7296559f5b6914cd2b40bbb46fe87ef8ebb6)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/45276222028/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/ig2gd5j93k3qvql83cpsqq2m8n1hjr8h-python3.13-numkong-7.8.7 \
  /nix/store/4k7q205azv0nqk4cc0yigrnp13zzkjbl-python3.13-albumentationsx-2.3.3-dist \
  /nix/store/jqchcvyq7vi2flvsfx5g2jph1yjdrwcc-python3.13-albucore-0.2.4-dist \
  /nix/store/ikhk1h9kkpxjgmgvjqki0c2angisfzg8-python3.13-albumentationsx-2.3.3 \
  /nix/store/9yjh0anjvhl01hc091icbmyp52c4k31j-usearch-2.26.0-lib \
  /nix/store/6a4jcxwck6bljq676nkr0vj1w8i9v99i-python3.14-albucore-0.2.4-dist \
  /nix/store/x7m6j07frafn1ap4p4lazspcyljrgshr-python3.14-usearch-2.26.0 \
  /nix/store/fnc5diglg6639y6ripcqfv566v6l63qz-python3.13-albucore-0.2.4 \
  /nix/store/azswginbklh48fy0418zjc2fw7j415hl-usearch-2.26.0-dev \
  /nix/store/9g22h0pi33skv9nhs902j3wa0v3lvg5l-python3.14-albucore-0.2.4 \
  /nix/store/lr97q6f60vmb12hrw308nlxa5cz7mwwd-python3.14-albumentationsx-2.3.3-dist \
  /nix/store/l8wqavyb4wacx2wlr73jgxhbxfjn0176-python3.13-numkong-7.8.7-dist \
  /nix/store/fr994y1j1d9hqqj0qmqy8bnpd0hx0ifi-python3.14-numkong-7.8.7-dist \
  /nix/store/3l5cypk8jahalwf4nmx5b2fiwl48gwy5-python3.14-albumentationsx-2.3.3 \
  /nix/store/hz27nsdwsldp9l3pw7a87j96n66gdw5v-numkong-7.8.7 \
  /nix/store/fya7dk58k8da4ck8w5hfcpfp1jjbk18y-python3.13-usearch-2.26.0 \
  /nix/store/9a3bk5czsws9m4f8hdmw904b8xrxryqy-python3.14-usearch-2.26.0-dist \
  /nix/store/mq5gc1l8nx4pzf9vq4rd1djmgniwqksj-numkong-7.8.7-lib \
  /nix/store/5i8ww935ngd3f23dm35zwlck7bv0igfg-python3.13-usearch-2.26.0-dist \
  /nix/store/sgp01mpkk5dmxhfww1x2kk3qvc5w7s5n-python3.14-numkong-7.8.7 \
  /nix/store/v4b5c2r3nsgqv41ilbibjjdd61as62ii-usearch-2.26.0 \
  /nix/store/inw91z6hvgbr0b1v590xy4xyk7nc2cvv-numkong-7.8.7-dev
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/zv3pxlqijamq3pv019sdc45j36mpw104-python3.14-numkong-7.8.7-dist \
  /nix/store/9rxz3rzr2lql0dnffgbfws99bi1l48gs-python3.14-albumentationsx-2.3.3 \
  /nix/store/y1pww47ms81bidlpcqmw47zjg3r8dcmi-numkong-7.8.7 \
  /nix/store/circjpwjikdaf5rqb431k4ixa51bjlhh-usearch-2.26.0 \
  /nix/store/x3lazz21p4nib582d3xh5p4kmcpv34rm-python3.14-albucore-0.2.4-dist \
  /nix/store/2id8pd30x5526m8yhz2fy23zrxqzb1vl-usearch-2.26.0-dev \
  /nix/store/md9lqcyjkm5d5qhc73b1m161m338vmni-python3.13-numkong-7.8.7-dist \
  /nix/store/kkwhjqvjcykisjlasi44di5q9722a9gn-python3.13-albumentationsx-2.3.3-dist \
  /nix/store/2w6gjjbnnn4s985rql7iggz32yfxdv4g-python3.13-albucore-0.2.4-dist \
  /nix/store/3y4v8d8zsby4z7d3bqss7y3wbfzzk7jw-python3.14-numkong-7.8.7 \
  /nix/store/n84ig28y69z0p35h7r0ai2nqsbjs4lbm-python3.13-usearch-2.26.0 \
  /nix/store/02a18bary5by7kxwa4vlni0n546h131d-python3.13-albumentationsx-2.3.3 \
  /nix/store/b8rcz95dn221qbgf6zyss58ii0a7x74a-python3.14-albumentationsx-2.3.3-dist \
  /nix/store/dxw43vnghq5y9pj1cqb9j3h5agxzcim8-numkong-7.8.7-dev \
  /nix/store/vagxs2npl144dqbb5ywr7dr8l2abrllw-python3.13-numkong-7.8.7 \
  /nix/store/md3r45s93r9q7w4x63rs5r9khjha37p5-numkong-7.8.7-lib \
  /nix/store/pl3mk8pwbrjbqysj3qx0x7ibjbw1vz2c-python3.14-albucore-0.2.4 \
  /nix/store/c2y83qzzrnq2sij78di20qdvsgjb4my9-usearch-2.26.0-lib \
  /nix/store/z7vvc62a832b9dd3arzdammfl0rvcz3i-python3.13-albucore-0.2.4 \
  /nix/store/vf59516dm3izkficq1ljc3w8945dz8c3-python3.14-usearch-2.26.0-dist \
  /nix/store/rg6x11a9bsc54zmx8k3hv4ydpazlmh2y-python3.14-usearch-2.26.0 \
  /nix/store/fqnh7b6fxhk8dkc95bvhnr5afy9215id-python3.13-usearch-2.26.0-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- music-assistant

  :white_check_mark: 10 packages built:

- numkong
- python313Packages.albucore
- python313Packages.numkong
- python313Packages.usearch
- python314Packages.albucore
- python314Packages.albumentationsx
- python314Packages.numkong
- python314Packages.usearch
- usearch
- python313Packages.albumentationsx

---
### `aarch64-linux`

  :x: 1 package failed to build:

- music-assistant

  :white_check_mark: 10 packages built:

- numkong
- python313Packages.albucore
- python313Packages.numkong
- python313Packages.usearch
- python314Packages.albucore
- python314Packages.albumentationsx
- python314Packages.numkong
- python314Packages.usearch
- usearch
- python313Packages.albumentationsx
