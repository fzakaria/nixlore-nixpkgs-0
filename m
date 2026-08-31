From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nmap: fix build withLua = false
Date: Mon, 31 Aug 2026 09:04:17 +0000
Message-ID: <558289.c5476153849@nixpkgs.nixlore.dev>
In-Reply-To: <558289@nixpkgs.nixlore.dev>
References: <558289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558289#issuecomment-5476153849
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 558289`
Commit: [`ec3c4d5c7a76be7f18e1ae571edfafa11bd130fa`](https://github.com/NixOS/nixpkgs/commit/ec3c4d5c7a76be7f18e1ae571edfafa11bd130fa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ec3c4d5c7a76be7f18e1ae571edfafa11bd130fa..pull/558289/head))
Merge: [`31b42a9701c37b4344c9d38929100b2539781963`](https://github.com/NixOS/nixpkgs/commit/31b42a9701c37b4344c9d38929100b2539781963)

Logs: https://github.com/hmenke/nixpkgs-review-gha/actions/runs/33374330688/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://hmenke.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    hmenke.cachix.org-1:Vxo5V5+3AoKc+zu/3MQaUqhPYtUfMwlu27jRYE3JZ/8=
  ' \
  /nix/store/xbg1f4qvzkcld5daj1gjj3ddbqi3ic5f-das-1.0.3-dist \
  /nix/store/akj3kla7j3r846r5d1s4nid8jy1i4k30-wordlists-26.11 \
  /nix/store/dzb28q0yi8cd0iv0b4hc1j3dxsc33k0g-perl5.42.3-ocsinventory-agent-2.10.5 \
  /nix/store/b6cflpsf55l4vmfk9w48358gbpcn6zsj-luminaut-0.13.2 \
  /nix/store/f9d3cw0ma0gx585djrif7srmh95jrhx7-luminaut-0.13.2-dist \
  /nix/store/cywlcd42xyjzq01cv296c909zcvfc8xq-das-1.0.3 \
  /nix/store/r9vaiimfy28p3g0v24z5ypfk5ripz52q-python3.13-netmap-0.7.0.2-dist \
  /nix/store/gbpbh6sx8mr0ih9fh9c9b8vlamgwqk4s-crowbar-4.2 \
  /nix/store/8i3z2mmfkjld8q2hsg7j52bp7rx8f6yr-check_ssl_cert-2.103.1 \
  /nix/store/d21z0mbpnl67b9zjf2dkssmv00px1478-zenmap-7.991 \
  /nix/store/ccbq6f9j6rasg6aib7f0qifia3m1alm7-netpeek-0.3.3 \
  /nix/store/jrnfcjxvaw6682f9gp15sl1jp1xj49dd-perl5.42.3-ocsinventory-agent-2.10.5-devdoc \
  /nix/store/3nqcpq1npq7iz64aag3s5wr90vwvl1fg-unimap-0.7.0 \
  /nix/store/4li5jf3fr8xrb0g8mi6cmkpy6l133syn-rmount-1.1.0 \
  /nix/store/9dwzrn9vhb9ir94ays2r4sq0qigd5rdg-rustscan-2.4.1 \
  /nix/store/c775sfzywbsnb5dbfhl5zchy3s53j0vq-nmap-7.991 \
  /nix/store/33y8anx5njhw0aqkq4zscb2h2w1i2nra-asn-0.81.1 \
  /nix/store/9plmskq6lnk3glm994klk6fdhr5nlya6-homeassistant-test-nmap_tracker-2026.8.3 \
  /nix/store/zd55p899bsm18nx9gji8fv3bqmrcr4d9-python3.14-netmap-0.7.0.2 \
  /nix/store/m3ljb46fdcmxbi0q0l4fkgkvgzy6h8q0-python3.14-python-nmap-0.7.1 \
  /nix/store/q0lrqd9g6a7m7hqdc13732rhc7qfncx7-python3.13-netmap-0.7.0.2 \
  /nix/store/p8l5zf9k3j4mcf90iq0dn3xfhihkpb2z-embedxpl-3.8.8-dist \
  /nix/store/j3w30hy8rr7838shpbw9whdqmnx8n3aw-zenmap-7.991-dist \
  /nix/store/ixj19xkmp9nxgvnf8ip0lq89yq0rpgvr-python3.14-python-nmap-0.7.1-dist \
  /nix/store/nbcswg693ij6l5nyzkmr4p46qvdr4y67-python3.14-netmap-0.7.0.2-dist \
  /nix/store/mdsys6j494arx2bhx0xr15km5gwshs4f-embedxpl-3.8.8 \
  /nix/store/2mzamgrfg2c42078w0pifdrad90wchy2-crowbar-4.2-dist \
  /nix/store/fk5fpjnjwmc5yn1nd0m45z0wpzdhaswi-python3.13-python-nmap-0.7.1 \
  /nix/store/kz3axz6n1sg2hhhnr1jr5q4wwp9c6amk-python3.13-python-nmap-0.7.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://hmenke.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    hmenke.cachix.org-1:Vxo5V5+3AoKc+zu/3MQaUqhPYtUfMwlu27jRYE3JZ/8=
  ' \
  /nix/store/6968xwxqi6gjwaka0ijq46pvi9vk2vy1-check_ssl_cert-2.103.1 \
  /nix/store/4wg9srya8h7sm1vgg3bswvgzig8yrbg6-python3.14-python-nmap-0.7.1 \
  /nix/store/fn5apwki2zkl69x15piabwm3szbfngs1-nmap-7.991 \
  /nix/store/561sywh82g54jgpvhsnqrypx0gqzhfv3-python3.14-netmap-0.7.0.2 \
  /nix/store/7ajiwpgvwwj7mfhjdkm1sbh7hf23l2dr-crowbar-4.2-dist \
  /nix/store/yd8yknwc8i5ak449rbnxxmlz01aiv4z4-python3.13-python-nmap-0.7.1-dist \
  /nix/store/kh6h0zj512klhzbxigr281r7fk15n6vq-embedxpl-3.8.8 \
  /nix/store/b3nc279jjsldhs5xs84pfj66m35izx4y-perl5.42.3-ocsinventory-agent-2.10.5-devdoc \
  /nix/store/dkm12ibwxxx5mhwsp8h7cqjyiw3v14rw-python3.13-netmap-0.7.0.2-dist \
  /nix/store/l6wdiskx7v9siml4yw95y5hfpbyazj85-luminaut-0.13.2 \
  /nix/store/vvixgrvsi03f9s389l0kvi382z2gag0h-crowbar-4.2 \
  /nix/store/1qpwv8vji0a4dv01z6i5mnyc1zp2ldwp-python3.13-netmap-0.7.0.2 \
  /nix/store/lwfbrj7xnsd197qjaa8rcy1vv1ly1mzi-luminaut-0.13.2-dist \
  /nix/store/hj9cf0c13bxkwlhzn9zhzgpfvbi33xc2-homeassistant-test-nmap_tracker-2026.8.3 \
  /nix/store/w1zxj47phf490rsrxfjzl472ilgbgsrs-netpeek-0.3.3 \
  /nix/store/6h0ijkv6fwikjn5fpkxib8ap6nvrrk45-asn-0.81.1 \
  /nix/store/yf1mk0c13qzw73466hsszdjfg1dx6s1d-python3.13-python-nmap-0.7.1 \
  /nix/store/d69y3qx22a725dsg5kqblmbwiviz3hmw-embedxpl-3.8.8-dist \
  /nix/store/cy9wma21c013amk1yhlfx8inkwfi8753-rustscan-2.4.1 \
  /nix/store/pp7a01w8k8x687645fkg1f8v308qxf7k-das-1.0.3-dist \
  /nix/store/xqr8lil8zck4p9iaw0id4rlv31mgnc5a-zenmap-7.991 \
  /nix/store/hviy1v88w9dv8vi4jsq4hfxi0081xbk2-unimap-0.7.0 \
  /nix/store/zdsk3yv442iacaazaxp4bl0bnkz1f5cx-wordlists-26.11 \
  /nix/store/iv116mf4wny8sci1r75csxa80xln6pfz-python3.14-python-nmap-0.7.1-dist \
  /nix/store/kvvds3rip8a61g5v19zkxvxbarl22qrg-zenmap-7.991-dist \
  /nix/store/ym82593gy7dcwi3ikbrr3h3rvbn0x03x-python3.14-netmap-0.7.0.2-dist \
  /nix/store/6jqqn167jnkd5x2jkgyvkxgkrr659s2r-perl5.42.3-ocsinventory-agent-2.10.5 \
  /nix/store/0x467g4lg0nvg82rr7i40xa9sbgknn17-rmount-1.1.0 \
  /nix/store/jf31lw5c13kkg8pgpwfrz4zp2b4pv3vj-das-1.0.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://hmenke.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    hmenke.cachix.org-1:Vxo5V5+3AoKc+zu/3MQaUqhPYtUfMwlu27jRYE3JZ/8=
  ' \
  /nix/store/b2kb3q471f9g7shvdgc9d440pn19f41h-python3.14-python-nmap-0.7.1 \
  /nix/store/826n0wjx3dvz1id9wjskbyqjy0875ljp-python3.13-python-nmap-0.7.1-dist \
  /nix/store/l78flxr8z0nacz6xcgd5ajf1ghw70d6r-nmap-7.991 \
  /nix/store/7zdg914x7ki0122jncarsw067p8f6nsc-python3.13-netmap-0.7.0.2 \
  /nix/store/5k73dg3g84b06s3y1ij0brz5ivpd250z-python3.14-netmap-0.7.0.2-dist \
  /nix/store/l9664s2l2h6qvbw7q9i3gvkigr4rm6gn-crowbar-4.2 \
  /nix/store/cx7r4wgkkgvd1ik6h980h7qzdgij0xw4-asn-0.81.1 \
  /nix/store/s76cz26cifs5pi467z0plbsfbqvvddzq-rustscan-2.4.1 \
  /nix/store/afz7wl7x10xghk1i69dz92whrcl56khi-perl5.42.3-ocsinventory-agent-2.10.5 \
  /nix/store/xw1gmz7sbz4k0y6b43fp9a9rn2h78cpa-unimap-0.7.0 \
  /nix/store/bdir5nrm15bs64ri82arprsd4bp88f05-python3.14-netmap-0.7.0.2 \
  /nix/store/1znry8fj56gba0mw4ykkk2gpb2i7rcfg-embedxpl-3.8.8-dist \
  /nix/store/68dqz06ajcslsfzhwk6fs8h2j7dg8psv-python3.14-python-nmap-0.7.1-dist \
  /nix/store/31g80gy0zgs3kyw1wr01lbgh95dqvcjg-python3.13-netmap-0.7.0.2-dist \
  /nix/store/s3c09ljg7gin0sdd7ragmrs0wryhkx93-crowbar-4.2-dist \
  /nix/store/38byw1i1ibjkymcv527gydw3g5c2gkq9-luminaut-0.13.2 \
  /nix/store/al7nxwg4rhnz6cxffc50fn18lx3bp563-python3.13-python-nmap-0.7.1 \
  /nix/store/7nz3vx2n1fk2ksbw4rhzd2w07bjc7wx0-luminaut-0.13.2-dist \
  /nix/store/5nx3pd2svl1aq0dicsn17ll8q965w22d-das-1.0.3-dist \
  /nix/store/sfnviqabqbzzf849sj59ia24js3iinks-das-1.0.3 \
  /nix/store/92aqjk1vdwh09g2cm8v3sa348fk4js3f-perl5.42.3-ocsinventory-agent-2.10.5-devdoc \
  /nix/store/j507nb7q54462cc7ckcvy692y7kn59xg-embedxpl-3.8.8 \
  /nix/store/bsvi07gids3w6k2mdnxb62bmir14fi8d-check_ssl_cert-2.103.1 \
  /nix/store/3613s3avhr9pv48vzf044dn6d0z0hf53-wordlists-26.11
```
---
### `x86_64-linux`

  :white_check_mark: 19 packages built:

- asn
- crowbar
- das
- embedxpl
- luminaut
- nagiosPlugins.check_ssl_cert
- netpeek
- nmap
- ocsinventory-agent
- python313Packages.netmap
- python313Packages.python-nmap
- python314Packages.netmap
- python314Packages.python-nmap
- rmount
- rustscan
- tests.home-assistant-components.nmap_tracker
- unimap
- wordlists
- zenmap

---
### `aarch64-linux`

  :white_check_mark: 19 packages built:

- asn
- crowbar
- das
- embedxpl
- luminaut
- nagiosPlugins.check_ssl_cert
- netpeek
- nmap
- ocsinventory-agent
- python313Packages.netmap
- python313Packages.python-nmap
- python314Packages.netmap
- python314Packages.python-nmap
- rmount
- rustscan
- tests.home-assistant-components.nmap_tracker
- unimap
- wordlists
- zenmap

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- zenmap

  :white_check_mark: 15 packages built:

- asn
- crowbar
- das
- embedxpl
- luminaut
- nagiosPlugins.check_ssl_cert
- nmap
- ocsinventory-agent
- python313Packages.netmap
- python313Packages.python-nmap
- python314Packages.netmap
- python314Packages.python-nmap
- rustscan
- unimap
- wordlists
