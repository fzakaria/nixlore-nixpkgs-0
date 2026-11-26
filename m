From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.oracledb: 26.1.0 -> 26.2.0
Date: Thu, 26 Nov 2026 04:48:08 +0000
Message-ID: <593093.c7182914824@nixpkgs.nixlore.dev>
In-Reply-To: <593093@nixpkgs.nixlore.dev>
References: <593093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593093#issuecomment-7182914824
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593093`
Commit: [`240e7aa6ce16a12a3615a35341188e01defca641`](https://github.com/NixOS/nixpkgs/commit/240e7aa6ce16a12a3615a35341188e01defca641) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/240e7aa6ce16a12a3615a35341188e01defca641..pull/593093/head))
Merge: [`a195b2e0708b7de1390e91bcaf09db144b0dc71b`](https://github.com/NixOS/nixpkgs/commit/a195b2e0708b7de1390e91bcaf09db144b0dc71b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45742687005/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a98q5kjqy07lfam0dvnw894q1qg8zpfz-python3.14-djangorestframework-stubs-3.16.8 \
  /nix/store/xdwncxad6591naiiapbb1yk8bv0ac7w2-python3.14-django-organizations-2.7.0 \
  /nix/store/magqfwn1zvfpcl8zyx85wswr0zw031kl-python3.13-django-organizations-2.7.0-dist \
  /nix/store/6sj85vnrgffi6fkz7xkf75h9hjbmd12g-python3.13-djangorestframework-stubs-3.16.8-dist \
  /nix/store/y4lrw2x2b16rd81a7l9sk352r7ly2hmw-python3.14-pyngo-2.5.0 \
  /nix/store/l1jprbzw440j9ids31nysmyxsh7n2yvf-python3.13-django-stubs-5.2.9-dist \
  /nix/store/yc72llnmzypnghmwih6hk11bkvvx0925-python3.13-pyngo-2.5.0-dist \
  /nix/store/2djf919z7ffzzlmj1qh319495pk9a4qb-python3.13-django-modeltranslation-0.20.6 \
  /nix/store/1b6xs47daxw72hgazy0jjd3m6hr5nk7q-python3.14-django-modeltranslation-0.20.6-dist \
  /nix/store/yidd4haxpmcv9p4x32qnw3hn1dr297dl-python3.13-django-autoslug-1.9.9 \
  /nix/store/qx01mq31055hxq73j25v630d7s8zdsyb-python3.14-django-autoslug-1.9.9-dist \
  /nix/store/n72dpavmzxvjf0hd2yixi7hpak9kvwby-python3.14-django-modeltranslation-0.20.6 \
  /nix/store/14hikrf7saxnpcljdxx5dv02xk0c21yj-glitchtip-7.0.0 \
  /nix/store/ls10g34rsqigmvc0xl5j04acj61vr9c9-python3.14-oracledb-26.2.0-dist \
  /nix/store/gamws4gacy123a1wscgmkh1wn5qs7plv-python3.13-oracledb-26.2.0-dist \
  /nix/store/pmd7vw7hkmv2sig6slf993778phrnjlh-python3.13-pyngo-2.5.0 \
  /nix/store/x11f606svdx3zx0wqw183p63n4zgkv5m-python3.14-pyngo-2.5.0-dist \
  /nix/store/2vyfvlixidkrakchz1hwr49v76gqrrl7-python3.13-django-modeltranslation-0.20.6-dist \
  /nix/store/kbgcfarmbwn36bf9gvzcwjprr8gs1bs1-python3.14-django-stubs-5.2.9 \
  /nix/store/jyhskl490ahs3wkpvdp9b2x7p16s74ci-python3.14-django-autoslug-1.9.9 \
  /nix/store/5n3jiqmvg4p85d2i15n069cmsy81dan2-python3.14-django-organizations-2.7.0-dist \
  /nix/store/3a6sscdhqjws8sy9dkc94xr392hlghfm-python3.13-djangorestframework-stubs-3.16.8 \
  /nix/store/rq0a02wrxs0hphvrzbqymkngi4sxf75j-python3.14-django-stubs-5.2.9-dist \
  /nix/store/n6fbvwhkjzf8wjz23hbdpslczbjwal45-python3.13-django-autoslug-1.9.9-dist \
  /nix/store/37f1md0zspg5qmd1xi8gp9vg04dcjjnx-sqlit-tui-1.6.5 \
  /nix/store/pc0w70maa2bx94hfq3g2g0vl6y0ypr9k-python3.13-django-stubs-5.2.9 \
  /nix/store/wxgh1kqirs5hqpzgaks24kp4147444zd-sqlit-tui-1.6.5-dist \
  /nix/store/acaa4svbqwbch82jil7jwis0zk0acvac-python3.13-oracledb-26.2.0 \
  /nix/store/svjzxsp4pwqx13hhjglcnpdmj4issqn0-python3.14-oracledb-26.2.0 \
  /nix/store/5nlhfxbz3n6hicspqnqix1kcx4mphp7j-python3.14-djangorestframework-stubs-3.16.8-dist \
  /nix/store/dm2h5mszviba301g77cf3wad9vinhwj5-python3.13-django-organizations-2.7.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v6csdfl488lbam2p8yzc5fshx8y1nxh1-python3.13-oracledb-26.2.0-dist \
  /nix/store/6fsl3z0fn513aqbbvgnbxsvwplr1vixr-python3.13-django-autoslug-1.9.9-dist \
  /nix/store/xkczq9s1svbbklcjq75yfmnlzd1z931y-python3.14-djangorestframework-stubs-3.16.8-dist \
  /nix/store/g32q3mq5yji18i68z857719ks6zrkn2p-python3.13-django-organizations-2.7.0 \
  /nix/store/l3fywqvb1pyymyav2mggfdvy53rddzr4-python3.14-djangorestframework-stubs-3.16.8 \
  /nix/store/35b2i3rf7rzlx34cw19mnpb7yl31gynj-python3.14-django-organizations-2.7.0-dist \
  /nix/store/v9i2iw7vk6z0aqd4n1y36q9lc4s6gdg2-python3.14-django-stubs-5.2.9 \
  /nix/store/fk1gg2849b90gbckkzvzgdk56wihyrcs-python3.14-pyngo-2.5.0-dist \
  /nix/store/slhh7smc9c5h44xs47p3nv6z0qlaqibl-python3.14-django-autoslug-1.9.9-dist \
  /nix/store/c7mg9zvc16shh732y6l0dmkcj22g837w-python3.14-oracledb-26.2.0-dist \
  /nix/store/y4m6zga1ikqqbijf4qxrb3xvgbg5c5nd-python3.14-django-stubs-5.2.9-dist \
  /nix/store/g06v89qfv91hji02g7r27cyj7sqmwcby-python3.14-oracledb-26.2.0 \
  /nix/store/xr2r3q6y79iaarv6y62fsl9y0pj1i2iq-python3.13-djangorestframework-stubs-3.16.8-dist \
  /nix/store/jq1c4i3l7mwdxmx1qv7a7r8yxkgi2hd8-python3.13-django-modeltranslation-0.20.6 \
  /nix/store/17fcl6mp2dpig8r0p0yfgj102dhbfznc-glitchtip-7.0.0 \
  /nix/store/d7jjya6gr11chpb29xs5gg2jmr37f3x0-python3.13-pyngo-2.5.0-dist \
  /nix/store/rh2c9wk5dpvm7zc5finsyh6rjd7d436s-python3.13-django-stubs-5.2.9 \
  /nix/store/0gqvs2mfp0ld1ayhkfvmhvvjqh77jd38-python3.14-django-organizations-2.7.0 \
  /nix/store/3jwc61mwnmgnn8j0cdhkq6szffkgilxx-python3.13-django-organizations-2.7.0-dist \
  /nix/store/r0v4r3amsk9yrkgyk57nk6ylj6clanpa-python3.14-django-modeltranslation-0.20.6-dist \
  /nix/store/9g07cwxrha35v37p3q1klb8jab8gjvpx-sqlit-tui-1.6.5-dist \
  /nix/store/pzb2zlcmwlky77bifkbh51xp6kjf7wjs-python3.14-pyngo-2.5.0 \
  /nix/store/312kbjpxkvxyl2661agm61x5sx1wgkd2-python3.14-django-modeltranslation-0.20.6 \
  /nix/store/rd94548s4v42s39j7ahcni58vxz0mj7r-sqlit-tui-1.6.5 \
  /nix/store/n1a6yjna22nkqsg105928hm76vwbhdff-python3.13-django-autoslug-1.9.9 \
  /nix/store/dsajaskq03wlzvi5c4l9w4cfwh1k214s-python3.13-django-stubs-5.2.9-dist \
  /nix/store/aimz48mqm2rc008i4r1q1q720hkd97m4-python3.13-djangorestframework-stubs-3.16.8 \
  /nix/store/0ma8kpbafw97ik4dhblpkl977g5452v0-python3.13-pyngo-2.5.0 \
  /nix/store/pjw5gka7vyz4q9lqqw7z41yyi2rn6a88-python3.13-oracledb-26.2.0 \
  /nix/store/q75mrxa12pyhnvkydq2ywmph6n3r7na0-python3.13-django-modeltranslation-0.20.6-dist \
  /nix/store/295cbiynb8kx9j7fbhnf0cljn38z43k4-python3.14-django-autoslug-1.9.9
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s4c39ga4ldmdafrpy5wiw3n42laxp7jc-python3.13-django-modeltranslation-0.20.6 \
  /nix/store/qmy0cpp1yd3n3aavlcb97k3wycw6lxar-python3.13-django-stubs-5.2.9 \
  /nix/store/hyisdayg8yfvh2czd6a4fn7i3jww9dnz-python3.14-pyngo-2.5.0-dist \
  /nix/store/sj8nw32hdzk76v87wf5ch8p3m0wyz40g-python3.14-django-modeltranslation-0.20.6 \
  /nix/store/pbxvsdpmzbbsfngsncacc0g3yd1jf7kl-python3.13-django-autoslug-1.9.9 \
  /nix/store/m6r54z6gz1ly6rsrly4g14hdja80szq2-python3.14-django-modeltranslation-0.20.6-dist \
  /nix/store/yp3vlkl6jqi25dw38ajxn57zy7wz6m85-python3.13-django-modeltranslation-0.20.6-dist \
  /nix/store/x0gv5d0s7z9lqgh7b09zf7f5ly444kjf-python3.14-django-organizations-2.7.0-dist \
  /nix/store/a2bmlyvmqqxjhspsll76lwsvb4hsgdi2-python3.14-djangorestframework-stubs-3.16.8 \
  /nix/store/diib5f8v66yr8bbd9ax6iaj61n51va13-python3.14-django-organizations-2.7.0 \
  /nix/store/51dy29gnrw4cn8gs087nfjyyw5bphvn2-python3.13-pyngo-2.5.0 \
  /nix/store/x9k8ja7b05f96xdfymy1ki0ckbf6y8h8-python3.14-oracledb-26.2.0 \
  /nix/store/v35lpmify5x3rap01q4sgj1w2g8rw85l-python3.13-djangorestframework-stubs-3.16.8-dist \
  /nix/store/pcx62zvanv540iw2gd5qj96555nm0lsn-python3.13-django-autoslug-1.9.9-dist \
  /nix/store/jxbdjx32q46vac482nkkc9fyf8gp9mlk-python3.14-django-autoslug-1.9.9 \
  /nix/store/flkb4rgd2m86rlqn60gqr1jxhswsnwyj-python3.14-django-stubs-5.2.9-dist \
  /nix/store/wy08qgzxy076rbrx6lzy3biis29mqnkv-python3.13-django-organizations-2.7.0 \
  /nix/store/1l4w15bxckny6sc04y8bdxm5zwgk6i92-python3.14-oracledb-26.2.0-dist \
  /nix/store/x5f7xb67lrankmlbk7vifs6qri5nqpi0-python3.13-oracledb-26.2.0-dist \
  /nix/store/w7zi7a9jmhvd654gcknjigi0mh5jxmsp-python3.13-pyngo-2.5.0-dist \
  /nix/store/m0bh2xzwhbdip359xghzwr7ybknwvqbl-sqlit-tui-1.6.5 \
  /nix/store/73znpripnw92hwy9gr99d2vbbawss2vy-python3.14-django-autoslug-1.9.9-dist \
  /nix/store/745rl94w2swk4f8mv5zf5ra5hldjr1hr-python3.14-django-stubs-5.2.9 \
  /nix/store/n1yc8gip1ys8k9vfx99byrywjjynsvmd-python3.13-oracledb-26.2.0 \
  /nix/store/krvryzjii0rpss22s2w3riw42b07pn1x-sqlit-tui-1.6.5-dist \
  /nix/store/9y10922hpwpnim1rd3qlb2670dw7nr4y-python3.14-djangorestframework-stubs-3.16.8-dist \
  /nix/store/kypiw0fad5c78mlmj5fiknlf42rakyx9-python3.14-pyngo-2.5.0 \
  /nix/store/2x7rxw8a3b546c1m0ik92qq3gq93jp34-python3.13-django-organizations-2.7.0-dist \
  /nix/store/a7i3zb47c56diinkid725ig69k4676v5-python3.13-djangorestframework-stubs-3.16.8 \
  /nix/store/fzw53yhpxxpar48zlik87s832xcbcpw3-python3.13-django-stubs-5.2.9-dist
```
---
### `x86_64-linux`

  :white_check_mark: 16 packages built:

- python313Packages.django-modeltranslation
- python313Packages.django-autoslug
- python313Packages.django-stubs
- python313Packages.djangorestframework-stubs
- python313Packages.oracledb
- python313Packages.pyngo
- python314Packages.django-autoslug
- python314Packages.django-modeltranslation
- python313Packages.django-organizations
- python314Packages.django-organizations
- python314Packages.djangorestframework-stubs
- python314Packages.oracledb
- python314Packages.pyngo
- python314Packages.django-stubs
- sqlit-tui
- glitchtip

---
### `aarch64-linux`

  :white_check_mark: 16 packages built:

- python313Packages.django-modeltranslation
- python313Packages.django-autoslug
- python313Packages.django-stubs
- python313Packages.djangorestframework-stubs
- python313Packages.oracledb
- python313Packages.pyngo
- python313Packages.django-organizations
- python314Packages.django-modeltranslation
- python314Packages.django-autoslug
- python314Packages.django-stubs
- python314Packages.django-organizations
- python314Packages.oracledb
- python314Packages.pyngo
- python314Packages.djangorestframework-stubs
- sqlit-tui
- glitchtip

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 15 packages built:

- python313Packages.django-autoslug
- python313Packages.django-modeltranslation
- python313Packages.django-organizations
- python313Packages.django-stubs
- python313Packages.djangorestframework-stubs
- python313Packages.oracledb
- python313Packages.pyngo
- python314Packages.django-autoslug
- python314Packages.django-modeltranslation
- python314Packages.django-organizations
- python314Packages.django-stubs
- python314Packages.djangorestframework-stubs
- python314Packages.oracledb
- python314Packages.pyngo
- sqlit-tui
