From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omniorb: 4.3.4 -> 4.3.5
Date: Thu, 12 Nov 2026 15:18:56 +0000
Message-ID: <587185.c6827629703@nixpkgs.nixlore.dev>
In-Reply-To: <587185@nixpkgs.nixlore.dev>
References: <587185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587185#issuecomment-6827629703
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587185`
Commit: [`13199be8cf1e8a4807a80a0891445ed9b8452df9`](https://github.com/NixOS/nixpkgs/commit/13199be8cf1e8a4807a80a0891445ed9b8452df9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/13199be8cf1e8a4807a80a0891445ed9b8452df9..pull/587185/head))
Merge: [`127f380dc0c49e357f20b9da85e57da94281316f`](https://github.com/NixOS/nixpkgs/commit/127f380dc0c49e357f20b9da85e57da94281316f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43242949590/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d7sb68gdmf4gw347k7z5zrj3wkcs6l6v-python3.14-quango-3.3.8-dist \
  /nix/store/8gidlz36z8ikibp28xh1m4vq45vml96v-python3.13-pluto-3.4.5-dist \
  /nix/store/y0jbndwyakgpf2k60gz2abigf5xilwaq-python3.13-omniorbpy-4.3.2-dev \
  /nix/store/g3dxf4j2523iqmbjjpnfsnqmygvdmp5z-python3.13-omniorbpy-4.3.2 \
  /nix/store/7vqpfa5a0dpf3g1fql45zl3nrfjjikib-python3.14-quango-3.3.8 \
  /nix/store/5cszdj5jys20n8xw0higlw1ncdngzwyd-python3.13-pluto-3.4.5 \
  /nix/store/ivyahllaj7vpm6iy7mglnky8mahzqglr-python3.13-pytango-10.3.1-dist \
  /nix/store/k8dq0p5a8cd88dpc177wqmr6y7ygcq2q-python3.14-omniorbpy-4.3.2 \
  /nix/store/0gm59pkj0gwabxr0w475s2pmhbrnnrz4-python3.13-quango-3.3.8 \
  /nix/store/jd4g4ph0aa1kja1brx8c1b1j4cf1gjv9-python3.14-pytango-10.3.1 \
  /nix/store/yl9kjgxlwf17yhzdj0g0x4ds24ci6iwh-python3.14-omniorbpy-4.3.2-dev \
  /nix/store/5493p3kq0fkc0ffr9pnq3h466jarj3yy-python3.14-pluto-3.4.5 \
  /nix/store/wx47hq83xw6ivaypk7jmy4qbhpcjsr33-python3.14-pluto-3.4.5-dist \
  /nix/store/wx1bsbg83iddajbh73p0d7m9wq9q37a5-tango-cpp-10.3.4.1 \
  /nix/store/zbshnblg0n2wy8bavbp4c1sd06ifjqak-tango-database-5.29 \
  /nix/store/c98c1h5859z66fggq6f1i9vp1g826w34-python3.13-quango-3.3.8-dist \
  /nix/store/a33pnv97v0n9lhx4i4f3gf67am7gf5yd-python3.14-pytango-10.3.1-dist \
  /nix/store/gfygm38s4b0nv4jqznvywi465qv9sf2f-python3.13-pytango-10.3.1 \
  /nix/store/6giq9xvd2ib0wwy1vrqwp0a68l9z349a-omniorb-4.3.5 \
  /nix/store/zzgnllivq134wmkc4h3fsxp4k8hqa068-omniorb-4.3.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/51cfmfh6d8p2svhl8nsyjg85k4paddif-python3.14-quango-3.3.8 \
  /nix/store/qghzc52yp0k0v9nx5i74m9g539gmlyz0-python3.13-pytango-10.3.1-dist \
  /nix/store/4bn817xdaqn0h0mbq1mqy23wvx4f53zm-python3.13-omniorbpy-4.3.2-dev \
  /nix/store/i18p3j3y0lc9917d10mncpcimq04p749-python3.13-quango-3.3.8-dist \
  /nix/store/q78ksj6wh2w7wrax909ifflnkfy69xs4-python3.14-pytango-10.3.1-dist \
  /nix/store/3wz96kyxvlkwni9hzncwsvqajg3r33mc-python3.13-pluto-3.4.5-dist \
  /nix/store/hzidqrmkzmcaqisk2sn93ran97g8nv8w-python3.13-pluto-3.4.5 \
  /nix/store/q9r03cxsdnlviyjg6z676f0jmgsy0va6-python3.13-quango-3.3.8 \
  /nix/store/8yqrg2007k5hybk114rmvd6vpdbs47d1-tango-cpp-10.3.4.1 \
  /nix/store/qclbvbzpqzfpg64xpqh3sh40r2i4mcha-python3.14-omniorbpy-4.3.2 \
  /nix/store/iq9qcbdaj34ld19zjx21wbdzzi8hwc8y-python3.13-omniorbpy-4.3.2 \
  /nix/store/rilqsq4gbzxbhysxcq1v1306bd1jk2xd-python3.14-omniorbpy-4.3.2-dev \
  /nix/store/5dl6z51jpmwr9dqs7r05wcpc0kgzmscf-python3.14-pluto-3.4.5-dist \
  /nix/store/lyflvv3x8spa1byy99r4ca75ms0vs3l5-python3.13-pytango-10.3.1 \
  /nix/store/5ax22g1q3lanjakvac0chm0b7lbiv82m-python3.14-quango-3.3.8-dist \
  /nix/store/vhrr3zbrfzmx4iyzzkb8fvb10hvlkn9w-python3.14-pluto-3.4.5 \
  /nix/store/f77allvqhqjvp0nhcw68mlk7sy0hd8vc-tango-database-5.29 \
  /nix/store/idqphkj7cshj11pfk9ad7pid4ikmzvig-python3.14-pytango-10.3.1 \
  /nix/store/14pcpncxsmczmlik969izfq8xdam5qgp-omniorb-4.3.5 \
  /nix/store/41vam89yxskzikdvrm7l6jxw32by6akx-omniorb-4.3.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9faflhq087qklzkjn4lnh9aamyhgcyid-omniorb-4.3.5 \
  /nix/store/qy85s06m894lkycq1abwafllq6b7mbcr-python3.14-omniorbpy-4.3.2 \
  /nix/store/yjlfym36hi7nr27a74da1xjfp1lzcj1i-python3.14-omniorbpy-4.3.2-dev \
  /nix/store/s55g60nlhhkhmpfra4qzjz7i2x16vifh-python3.13-omniorbpy-4.3.2-dev \
  /nix/store/frm2gl1c9zfa3gdx3in0mbmq9ni417q5-omniorb-4.3.5 \
  /nix/store/b8f6djdsq2iyvmix4qpvp6s4cvlb2g4d-python3.13-omniorbpy-4.3.2
```
---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

- python313Packages.omniorb
- omniorb (python314Packages.omniorb)
- python313Packages.omniorbpy
- python313Packages.pytango
- python314Packages.omniorbpy
- python314Packages.pluto
- python314Packages.pytango
- python314Packages.quango
- tango-cpp
- python313Packages.pluto
- python313Packages.quango
- tango-database

---
### `aarch64-linux`

  :white_check_mark: 12 packages built:

- python313Packages.omniorb
- python313Packages.omniorbpy
- omniorb (python314Packages.omniorb)
- python313Packages.pytango
- python314Packages.omniorbpy
- python314Packages.pluto
- python314Packages.pytango
- python314Packages.quango
- tango-cpp
- python313Packages.pluto
- python313Packages.quango
- tango-database

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- omniorb (python314Packages.omniorb)
- python313Packages.omniorb
- python313Packages.omniorbpy
- python314Packages.omniorbpy
