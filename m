From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.coredis: 6.7.0 -> 6.9.0
Date: Fri, 23 Oct 2026 19:05:53 +0000
Message-ID: <546100.c6372631653@nixpkgs.nixlore.dev>
In-Reply-To: <546100@nixpkgs.nixlore.dev>
References: <546100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546100#issuecomment-6372631653
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 546100`
Commit: [`c6c40b9eb3b10a6ef19498f98eea67f657fa56ef`](https://github.com/NixOS/nixpkgs/commit/c6c40b9eb3b10a6ef19498f98eea67f657fa56ef) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c6c40b9eb3b10a6ef19498f98eea67f657fa56ef..pull/546100/head))
Merge: [`2afc45a7ad4a04d198fc716b39e4be8504b0d329`](https://github.com/NixOS/nixpkgs/commit/2afc45a7ad4a04d198fc716b39e4be8504b0d329)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39991127666/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0cdbdxiky426s9pmqhcm6hv4cphgd8qf-python3.14-limits-5.8.0 \
  /nix/store/ibhnh0wp2hzwv41fmc9ags1v04dbnq2m-python3.13-limits-5.8.0-dist \
  /nix/store/h5r86915r7b3jf4sflpb3pra2nnyk2ql-python3.13-OctoPrint-1.11.8-dist \
  /nix/store/q080pg3ilwn3z1ljvfvhj1l0kwf11pki-python3.13-OctoPrint-1.11.8 \
  /nix/store/hbd0m82f1hf72brsbjp9kw7byr99q585-fittrackee-1.3.6-dist \
  /nix/store/8wx3hsz1xqf4hf7a2hwkzp2pkc606km2-python3.13-flask-limiter-4.1.1-dist \
  /nix/store/c60j87zi5bi087i86b90w9yj66g95bam-python3.14-slowapi-0.1.10-dist \
  /nix/store/wrd2fmxl2f7bg2f7v2m6zwp7a8wnkbrj-python3.13-slowapi-0.1.10-dist \
  /nix/store/kshscppcif513n8hcz1dnvqp2s3vxkrm-dnsrecon-1.6.3-dist \
  /nix/store/byxhqrp4qmfdpyfqgbqqvs7zqhqq22bm-qbit-manage-4.14.0-dist \
  /nix/store/3s6f49crvvnzvisx44w9cj6kqr1x3mrn-python3.14-flask-limiter-4.1.1 \
  /nix/store/7h5gs23b0yvvsv80r5dpzvb1813phlxk-python3.14-gitingest-0.3.1-dist \
  /nix/store/v4psyxhw5za7ryqh798jqyf3mg06fj9x-python3.13-slowapi-0.1.10 \
  /nix/store/q86v1x9naqzqxhrnxycp61a8z33awpyl-python3.14-limits-5.8.0-dist \
  /nix/store/fvk0zjg88vcw9c9rrlz6yaw411ygfdhw-theharvester-4.11.1 \
  /nix/store/dlhjx479lklgwm6f6r1razsny6pc9n0m-python3.14-coredis-6.9.0 \
  /nix/store/iimi2b81q2k55kzxn963jnhjkn3vbpa3-qbit-manage-4.14.0 \
  /nix/store/yci08710ykhvhaq6jxzb0gf2a77c2rxd-python3.13-gitingest-0.3.1 \
  /nix/store/a00iwpdn8xfyrrc40hph1v3m8z6n0zjd-python3.14-gitingest-0.3.1-dist \
  /nix/store/xy3hf0zvsq9r6kpfgjwqa1nhz7hplpsw-python3.13-gitingest-0.3.1-dist \
  /nix/store/xhddami7iqkih6rkgz8jymld456awdp5-python3.14-flask-limiter-4.1.1-dist \
  /nix/store/7nwychlkfgr3ig02p7pr067hggmpj5s3-calibre-web-0.6.27 \
  /nix/store/4wnq4w63agdpb3yiapy0j8469bypsy2m-python3.13-flask-limiter-4.1.1 \
  /nix/store/b1p8ildswr85h7nrl49q1yz1z3xdl7cz-python3.13-coredis-6.9.0-dist \
  /nix/store/y1y26pm8y5bq1lwq4pgjfdw6hasjfxxy-theharvester-4.11.1-dist \
  /nix/store/852w0yrn5qg2yhrk51appypyzmi829hj-python3.14-gitingest-0.3.1 \
  /nix/store/jbwn2jk6mprks3ymadyz4p6hl4p7a3zy-python3.13-coredis-6.9.0 \
  /nix/store/lmywahzpj86ffdjvl415301ymrnrjwzj-python3.14-gitingest-0.3.1 \
  /nix/store/5gxrjmmawx0wj9rlaf8kcr5arpgzfn25-python3.13-limits-5.8.0 \
  /nix/store/2bylin4sf8hp48mzbmgwzxhlb29fs1xc-frigate-0.18.2 \
  /nix/store/vcr122wnpglkf9w1ba2vjrfq8d2jbgig-dnsrecon-1.6.3 \
  /nix/store/xb4xz6blhfgzmszc6dzvqmd8jnkma9m4-python3.14-coredis-6.9.0-dist \
  /nix/store/ga8ijwd2pqzlmdl4w5mn3zfxd4w8nyvs-fittrackee-1.3.6 \
  /nix/store/99dyyl2nkm275ryyfy3l3sgsxpyikq4r-calibre-web-0.6.27-dist \
  /nix/store/j34xj9nf99407skd0k8h7ympp3hfxnz1-python3.14-slowapi-0.1.10
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sc9n0w67c9zy52xnqd6d3jpdd138gnpi-python3.13-flask-limiter-4.1.1-dist \
  /nix/store/23h6vl4p5zsacpg1x91gncblnjpmjyzq-dnsrecon-1.6.3 \
  /nix/store/gdmsjqk0xyapsvx5fc5nc331rnrjyfr5-python3.13-limits-5.8.0-dist \
  /nix/store/1xl5sx46kzg6b2w6h0s3sq358rngq7g2-dnsrecon-1.6.3-dist \
  /nix/store/hivf83s31j0hbk7jyl0llm7sr8g8nlkx-calibre-web-0.6.27-dist \
  /nix/store/7iyv4gdcmb0almq7s3s3j4gd0ay605pj-python3.14-gitingest-0.3.1-dist \
  /nix/store/inx9rfynqayvp282jhvyvwi9bk7h9gkw-python3.13-gitingest-0.3.1-dist \
  /nix/store/zpax6z3xaga2dy14sgqg5wlsdlnpmxn3-python3.13-coredis-6.9.0 \
  /nix/store/26pzpcyfaba0lv11b8l0404vrdj2wxdf-python3.14-slowapi-0.1.10 \
  /nix/store/z2vpcm3fs4k1ydg6jbb2c6gs1y6dgy2f-python3.14-gitingest-0.3.1 \
  /nix/store/pr7zxwhrrpcv3vs59qq0i2nxsxg8j083-python3.14-coredis-6.9.0 \
  /nix/store/57bm82c634i76knd33xx4izsqf2j6rkb-python3.14-flask-limiter-4.1.1 \
  /nix/store/0hc3x9d6ggpz26bz8g2vbd3fjsrlihyr-python3.14-gitingest-0.3.1-dist \
  /nix/store/xanh1z4ak9qnkrxxhjbl115jkfv38sd1-python3.14-limits-5.8.0-dist \
  /nix/store/mgigsf978d88p8czn1fgm9hi6b8i6j78-python3.13-coredis-6.9.0-dist \
  /nix/store/p7x56y0ddjdl8ljvd5ax9ggcqibm8xzh-python3.13-limits-5.8.0 \
  /nix/store/dcmxywqjj7r6pi18wknfnlf034j46qjf-python3.14-slowapi-0.1.10-dist \
  /nix/store/0wan2xm1v8wm1wpl4vyvlly96sbx6s7g-fittrackee-1.3.6 \
  /nix/store/882ba9b2v7q57c4g4gkq3rh29xkgyfd3-qbit-manage-4.14.0 \
  /nix/store/d06kc29z98311s6rcp2qjddfrs6xyw6x-calibre-web-0.6.27 \
  /nix/store/9ylyyrsy7f9jpmk4x6wrzlcy9iyhr28i-python3.13-flask-limiter-4.1.1 \
  /nix/store/pb0dqc85aa8i1xh6p8zdfl6ijhmxrxcc-python3.13-gitingest-0.3.1 \
  /nix/store/5dw0hd4mg3kz9svcg1pm29halgwymm4q-theharvester-4.11.1-dist \
  /nix/store/zwjl0kdfwa2zi8rh4qdvhgchcxaiw54p-python3.13-slowapi-0.1.10 \
  /nix/store/25kcv9gakz82f1c40swjsclq8lfw4dwg-python3.14-limits-5.8.0 \
  /nix/store/0kaxqkpspzw6ch6haj7pj3ndy053phma-theharvester-4.11.1 \
  /nix/store/aasgdlmx9a1k3h60rm532rbad8llh513-python3.13-slowapi-0.1.10-dist \
  /nix/store/z7sk4kihrhgf9yxb7cd72a6dj8isldrh-python3.13-OctoPrint-1.11.8-dist \
  /nix/store/sf9m3pqha22ksk72psfyc3pv1vzcdc7s-python3.14-flask-limiter-4.1.1-dist \
  /nix/store/lazqxjnj8cfpcgg6cikmv9s05bpwns7l-python3.14-coredis-6.9.0-dist \
  /nix/store/kqyhv7d85v0507g8l6vayxm4a0vhnzpr-frigate-0.18.2 \
  /nix/store/knyp45y6fsqcbkjs0mwrjr32wz9kw8js-fittrackee-1.3.6-dist \
  /nix/store/af43x0z74i2y5dbjcpx98a0gf2cayaif-qbit-manage-4.14.0-dist \
  /nix/store/f8p3p47227ldidmsp54m2g6gjqhws7x5-python3.13-OctoPrint-1.11.8 \
  /nix/store/6d1c5csrzlc62d8gvz2pbb3dd6arn5ag-python3.14-gitingest-0.3.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8jc8pas0x6bncby74myrrpa3s1p6bm5r-python3.13-coredis-6.9.0-dist \
  /nix/store/ppkcsigivs790dmp9hqafy2zsw6bcvj1-python3.14-coredis-6.9.0 \
  /nix/store/drlsj8a3qkgj9hb55xf9av88v0zb0vf3-python3.14-coredis-6.9.0-dist \
  /nix/store/hvcfr1w0m85wp3jx8kgdj371n2fppag0-python3.13-coredis-6.9.0
```
---
### `x86_64-linux`

  :x: 4 packages failed to build:

- irrd
- libretranslate
- python314Packages.libretranslate
- python313Packages.libretranslate

  :white_check_mark: 18 packages built:

- dnsrecon
- calibre-web
- gitingest
- fittrackee
- octoprint
- python313Packages.coredis
- python313Packages.flask-limiter
- python313Packages.gitingest
- python313Packages.limits
- python313Packages.slowapi
- python314Packages.coredis
- python314Packages.flask-limiter
- python314Packages.gitingest
- python314Packages.limits
- python314Packages.slowapi
- qbit-manage
- theharvester
- frigate

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- irrd
- libretranslate
- python314Packages.libretranslate
- python313Packages.libretranslate

  :white_check_mark: 18 packages built:

- dnsrecon
- calibre-web
- gitingest
- fittrackee
- octoprint
- python313Packages.coredis
- python313Packages.flask-limiter
- python313Packages.gitingest
- frigate
- python313Packages.limits
- python314Packages.coredis
- python314Packages.flask-limiter
- python314Packages.gitingest
- python314Packages.limits
- python314Packages.slowapi
- qbit-manage
- theharvester
- python313Packages.slowapi

---
### `aarch64-darwin` (sandbox = true)

  :x: 17 packages failed to build:

- calibre-web
- dnsrecon
- gitingest
- libretranslate
- octoprint
- python313Packages.flask-limiter
- python313Packages.gitingest
- python313Packages.libretranslate
- python313Packages.limits
- python313Packages.slowapi
- python314Packages.flask-limiter
- python314Packages.gitingest
- python314Packages.libretranslate
- python314Packages.limits
- python314Packages.slowapi
- qbit-manage
- theharvester

  :white_check_mark: 2 packages built:

- python313Packages.coredis
- python314Packages.coredis
