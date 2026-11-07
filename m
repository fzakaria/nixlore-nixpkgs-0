From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] highlight: 4.21 -> 4.22
Date: Sat, 07 Nov 2026 11:57:21 +0000
Message-ID: <583863.c6706633793@nixpkgs.nixlore.dev>
In-Reply-To: <583863@nixpkgs.nixlore.dev>
References: <583863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583863#issuecomment-6706633793
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 583863`
Commit: [`e9363c4ec5ca57c7fef2aaaa7d40c8cdb6de8fd2`](https://github.com/NixOS/nixpkgs/commit/e9363c4ec5ca57c7fef2aaaa7d40c8cdb6de8fd2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e9363c4ec5ca57c7fef2aaaa7d40c8cdb6de8fd2..pull/583863/head))
Merge: [`46909b80f3b8ae748fe77e37fb4285c95b0010b9`](https://github.com/NixOS/nixpkgs/commit/46909b80f3b8ae748fe77e37fb4285c95b0010b9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42358495451/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2jp91zk4gpzlri4pzhxy4l7hk6vgalj9-ranger-1.9.4-unstable-2026-09-09 \
  /nix/store/5wpq19rmj3rbmj9j19a924ajqhssdm38-perl5.42.3-public-inbox-2.1.0 \
  /nix/store/3dg89bm9rwl1ca8nijavs5498sarf1vs-asciidoc-full-10.2.1-dist \
  /nix/store/sbqs1n5l0hnwsfdqpwqsb9x6c9p4d70g-asciidoc-full-with-plugins-10.2.1-dist \
  /nix/store/h0wx63rapds9rh1c1ymy4kiza1vjwa2s-disorderfs-0.7.0 \
  /nix/store/2b9my3znbm8ssp7q24a3jhb1g85xil8w-asciidoc-full-with-plugins-10.2.1 \
  /nix/store/v3gjds36q630703ad9b2af41cjzmvn9p-ikiwiki-3.20200202.3 \
  /nix/store/marycwq0079rxkxzr7vdb8y5b4yz6794-highlight-4.22 \
  /nix/store/z3wy1apbjq67nf0na9shn20qzc8xl9kn-evolution-with-plugins \
  /nix/store/lvi9c69aq165ccsq86rvwancg3973x7d-clevis-22-man \
  /nix/store/xj7n2wdv5hh73admfidyrg7hv625bqvi-almanah-0.12.4 \
  /nix/store/v5cjqn4k8aj4fr37abswls3kibfq8rph-clevis-22 \
  /nix/store/h4irnkp2chm87ivps2hfp7rklyjxps80-perl5.42.3-public-inbox-2.1.0-devdoc \
  /nix/store/rsp7i6i7nmm0h6wcp6zshn2drsgcm93p-luksmeta-10 \
  /nix/store/ssqpisfgbffh04sjh99dbw88xznxzwhw-ranger-1.9.4-unstable-2026-09-09-dist \
  /nix/store/9mzh3fp9wb164jd0bwj06zplvr0fs841-perl5.42.3-public-inbox-2.1.0-sa_config \
  /nix/store/m58ijzgpw9n6s5lpm8kzry7lm2j4n1y9-tang-15-man \
  /nix/store/ys8kxxkdb7k3rqpci9ry8izjfq3r4k4v-tang-15 \
  /nix/store/87dgcknl25mk78lk19nqnmmgnz4jzvzs-evolution-3.60.2-man \
  /nix/store/l0vkiw1vkk7r9955cz6y9zqfv65dbmlg-evolution-3.60.2 \
  /nix/store/zj8fzzs84kvr2fwaj996ck600d78i3n7-ikiwiki-3.20200202.3 \
  /nix/store/bk378nwb9n9pcz1habq1pbx64b1z2hqn-evolution-ews-3.60.2 \
  /nix/store/2808632ix1355v5138gy9drhp7kxddl7-asciidoc-full-10.2.1 \
  /nix/store/32jl93a04yvahf7hnrm9rd8wrc5ykd0h-rep-0.2.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yx6vq1c3i8j8r0ggxy5zp4b8jdjhbvps-highlight-4.22 \
  /nix/store/5ij7xvdxnmc1fia1l1wfj3jylp1z83bp-clevis-22-man \
  /nix/store/06pww4rvbv3q5ry1gj3lr42zr1m979f9-evolution-ews-3.60.2 \
  /nix/store/9vwa4jcbidcw8h5sa53lbkrrakdj37m5-luksmeta-10 \
  /nix/store/2c9dcs3yavq6jrp4kxlkz305ijlxy5x5-asciidoc-full-10.2.1-dist \
  /nix/store/8zz30r1dshc61m0j510bcydzib7nxpws-disorderfs-0.7.0 \
  /nix/store/33hd38rxxll532hndl5rvb287vgsc5d6-evolution-with-plugins \
  /nix/store/d5rgrfk5maddmvanb9hvj6kq2897xwh1-tang-15 \
  /nix/store/wwqb8n7xg6l7fhw3a1qj1v93pfjwml9m-ranger-1.9.4-unstable-2026-09-09-dist \
  /nix/store/6ibq030nr5mg23axgigjjwx17ljkhd8j-tang-15-man \
  /nix/store/64va0700qsgc0y4s43cnprbxq8hrxajf-ikiwiki-3.20200202.3 \
  /nix/store/ylkc6chpfkgf4wcagwr37pd1k3aq0s2h-rep-0.2.2 \
  /nix/store/mwsm8kqbk7k6g53h76as5jq8vps37nhr-clevis-22 \
  /nix/store/c3pn3vkm0gk58anp84n54r9333l5pv8i-ranger-1.9.4-unstable-2026-09-09 \
  /nix/store/3n8j6294p057y010998r86g7mahx66pc-asciidoc-full-with-plugins-10.2.1 \
  /nix/store/wpdx7078knvxpns984wx2c2k1n87ymma-almanah-0.12.4 \
  /nix/store/jhjlp9j9v7z4rq2ylij5lxv8faa6vzzh-evolution-3.60.2 \
  /nix/store/b4hk96692xrbvwda423zdzk1pswa333l-asciidoc-full-with-plugins-10.2.1-dist \
  /nix/store/pwkfh9wyypyjyyzka0s7fsimiy4blapp-perl5.42.3-public-inbox-2.1.0-sa_config \
  /nix/store/9x7g1qjs914xxlzl1rzjg280xlns0b2f-perl5.42.3-public-inbox-2.1.0-devdoc \
  /nix/store/almav0n6xc93msn4jw9mcl73rwbdm62a-perl5.42.3-public-inbox-2.1.0 \
  /nix/store/mcmrxgvmks2lg758kjpcs00hxysgc60f-ikiwiki-3.20200202.3 \
  /nix/store/rpgsfzwn6hcyaj7zgp423m7xdf79gs30-evolution-3.60.2-man \
  /nix/store/1axb0kpg5y6ca7hs9vd75pxv19jwk08j-asciidoc-full-10.2.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wfpadjsac3l5w5b4ry4y3b2wkl8wqhzx-highlight-4.22 \
  /nix/store/p9fajcm7v5x9k9cfpd1h71m8hsmwbn2z-ranger-1.9.4-unstable-2026-09-09 \
  /nix/store/rg3iks8vv5d84dwgpifnj3d0x9bibhzk-perl5.42.3-public-inbox-2.1.0-sa_config \
  /nix/store/wmv3hh3b909vaz35fz6cmrlvplbz84r6-asciidoc-full-10.2.1-dist \
  /nix/store/qkdimy1xx3fyfk9nwd2szqgaw1bmn4m1-perl5.42.3-public-inbox-2.1.0 \
  /nix/store/nzi4aaqk576vlvn4x5a137dhxj084l3p-asciidoc-full-with-plugins-10.2.1-dist \
  /nix/store/1kjjggkjmq7xcvf2s36gpnm6hy866jk3-asciidoc-full-10.2.1 \
  /nix/store/hkd1z58iz572hcpbgjkq40mlv395sb5i-ranger-1.9.4-unstable-2026-09-09-dist \
  /nix/store/l0vk4174ls4dzj8dfpmkfabpmdqakf3s-perl5.42.3-public-inbox-2.1.0-devdoc \
  /nix/store/s7w843g9m44m0ybk1v7v8vh05gragz7z-asciidoc-full-with-plugins-10.2.1 \
  /nix/store/1slp8z4zmnlbihn58pza07q1sp3i0ig0-rep-0.2.2
```
---
### `x86_64-linux`

  :white_check_mark: 16 packages built:

- asciidoc-full
- asciidoc-full-with-plugins
- clevis
- disorderfs
- evolution
- evolution-ews
- highlight
- evolutionWithPlugins
- almanah
- ikiwiki
- luksmeta
- public-inbox
- ikiwiki-full
- rep (kakounePlugins.rep)
- tang
- ranger

---
### `aarch64-linux`

  :white_check_mark: 16 packages built:

- asciidoc-full
- asciidoc-full-with-plugins
- disorderfs
- clevis
- evolution
- evolutionWithPlugins
- highlight
- evolution-ews
- almanah
- ikiwiki
- luksmeta
- public-inbox
- ikiwiki-full
- rep (kakounePlugins.rep)
- tang
- ranger

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- asciidoc-full
- asciidoc-full-with-plugins
- highlight
- rep (kakounePlugins.rep)
- public-inbox
- ranger
