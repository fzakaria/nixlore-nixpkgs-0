From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lingva: 5.0.6 -> 5.0.7
Date: Fri, 23 Oct 2026 04:59:46 +0000
Message-ID: <558295.c6357764176@nixpkgs.nixlore.dev>
In-Reply-To: <558295@nixpkgs.nixlore.dev>
References: <558295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558295#issuecomment-6357764176
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 558295`
Commit: [`dbd8fef2f97665ab078131fef42c5b2e13bb2f8d`](https://github.com/NixOS/nixpkgs/commit/dbd8fef2f97665ab078131fef42c5b2e13bb2f8d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dbd8fef2f97665ab078131fef42c5b2e13bb2f8d..pull/558295/head))
Merge: [`6398744a4fefdc8748af9e58d86b38b227b23a1a`](https://github.com/NixOS/nixpkgs/commit/6398744a4fefdc8748af9e58d86b38b227b23a1a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39895762593/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p3gj0vgwxmg9424gnxds7bvi75yvg3ll-python3.14-lingva-5.0.7-dist \
  /nix/store/83zjzja2j04zp3kgy6xv8pb3dxsnjjrr-homeassistant-test-workday-2026.10.2 \
  /nix/store/ibr7d9s71mfc4lkchla6i22lgkfydavj-python3.13-lingva-5.0.7-dist \
  /nix/store/k8i28bhv4p33x4x30dhlzkz0ffxchkcw-python3.13-prophet-1.3.0-dist \
  /nix/store/p1mybr1s61xd9zss7z1ja1xrwhywpg7g-python3.14-arelle-2.39.10-dist \
  /nix/store/x53499x1lkzhcj9imdnrz0aaskngxlby-python3.14-arelle-2.39.10-doc \
  /nix/store/s2jfff5rhn7fd2xjkz9shjrgspghwkxp-python3.14-arelle-2.39.10 \
  /nix/store/q2zkbv7dp6xzimnydcy3fly184hbqjqg-python3.13-prophet-1.3.0 \
  /nix/store/5gk9ymy3lpqz0hnsgf5cp9rr6yf2jy3w-calcure-3.4-dist \
  /nix/store/md1m4wb16jj9xlwf7yxzw7y3lr2xfj0d-python3.14-holidays-0.107 \
  /nix/store/ivf9i96bpw80iadm3ssjid67laaa0sgm-calcure-3.4 \
  /nix/store/zki0ls5ryf6hdaziszvnzdmmadsilyv8-python3.14-holidays-0.107-dist \
  /nix/store/xd7n0408j2vhiinyh2apzsimgj854jjj-python3.13-holidays-0.107 \
  /nix/store/2x9710072lp45lxj8802c6wxmrv7rrvk-python3.14-lingva-5.0.7 \
  /nix/store/4dldgf8c35hknhr7dcma5swraq3chvrd-homeassistant-test-holiday-2026.10.2 \
  /nix/store/ag3h7xkd25xig85j55mm0j1pk4c8iah4-python3.13-holidays-0.107-dist \
  /nix/store/yah9rxm5xvrw0m0h9n6bl0n48aq09frq-python3.14-prophet-1.3.0-dist \
  /nix/store/aafs1iyn5cimllkx1q7mmcmy4ydy33zf-python3.14-prophet-1.3.0 \
  /nix/store/v2c8s8m4xwdf4iwk31xxc5nf0fgzb3kh-python3.13-lingva-5.0.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mvf90sg6rgqchcwkhnqnlb5myjvnjhki-python3.14-holidays-0.107 \
  /nix/store/mrsdpnqxacsm37vyk35b4pacgjc1789s-python3.13-prophet-1.3.0-dist \
  /nix/store/n2fs6ywm1q4q7542m494r2pfvzspbm2g-python3.14-prophet-1.3.0-dist \
  /nix/store/j1lwczjk2hi4dpz1kdjj5kxpw6wgvjxc-calcure-3.4 \
  /nix/store/c1icnj26p7j00xayvqv98hia4bla2al5-python3.14-lingva-5.0.7 \
  /nix/store/mgizrm5krf12cqnd3z1fvrkk46v625ah-python3.13-prophet-1.3.0 \
  /nix/store/ns35110p5mi8h986zjq5z13qy00rpl10-python3.14-arelle-2.39.10-doc \
  /nix/store/g76kqv2xcs1576yy9bxjjan8rzfjhk7q-python3.14-arelle-2.39.10 \
  /nix/store/rqnh60xqq8b4xwq9gbqq5p02bp3zi1j9-homeassistant-test-workday-2026.10.2 \
  /nix/store/kpzvpmqrcwjzqkmx0yp81hzgzw7zwq62-python3.14-arelle-2.39.10-dist \
  /nix/store/640ll9ng22pjqnldv35vlw74allh5yfg-python3.13-holidays-0.107 \
  /nix/store/4c0p8nb5myzpwmknq4i4gx97k6q1ycb2-python3.13-lingva-5.0.7 \
  /nix/store/j6yhjc6bj7zk9frsdr4rmy3zkw40czy5-homeassistant-test-holiday-2026.10.2 \
  /nix/store/41syqkwb9h6c0jmqc7p71lrg2pnaiazg-python3.14-holidays-0.107-dist \
  /nix/store/kz3p8ymc9w7ng5l2p683rbqpx3jf2him-python3.14-lingva-5.0.7-dist \
  /nix/store/4vh178d2f1jgicd7pfcszc55rwf6yffv-calcure-3.4-dist \
  /nix/store/rybz863v9x0j2am4hr57jnrdh5q3p0n1-python3.13-holidays-0.107-dist \
  /nix/store/j7asy9zgxbizbp6ab5630n9awmv43r68-python3.14-prophet-1.3.0 \
  /nix/store/viglp3sqfbrfvcin11iy5jgdhj7rdsmh-python3.13-lingva-5.0.7-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p8fjxqak5z8jbbp119f7jk15027pzxql-python3.14-prophet-1.3.0 \
  /nix/store/l90fprwhkwr6gib5naxdhb4fgb7c266g-python3.13-prophet-1.3.0-dist \
  /nix/store/7pq0kclag6ww8pcv974njln3mpmr4y49-python3.14-arelle-2.39.10-doc \
  /nix/store/pjnibsx6fh7gp4mrpfqhd3qa1vgy974w-python3.14-holidays-0.107-dist \
  /nix/store/mhl5d0fqwcg0g78fldcbb0d1b6ahnagw-python3.13-prophet-1.3.0 \
  /nix/store/71qw0377baqw79s7l0gb55wxksbxg7ia-python3.13-holidays-0.107-dist \
  /nix/store/1yg0ccq8md2a83vb1pij524csxk0xjjc-python3.13-holidays-0.107 \
  /nix/store/vb7xsmcvriyxv7yxlyfhpyv1gkn4yr3v-python3.13-lingva-5.0.7-dist \
  /nix/store/fjgpc4pm5jbakifrldgb0wv9685fvfy2-calcure-3.4 \
  /nix/store/93q6s9gyxbj5zfa8y7zsxlawcfbmypbp-python3.13-lingva-5.0.7 \
  /nix/store/pwwvsvpqly0k2gxbd0l2mq590slifjjg-python3.14-arelle-2.39.10-dist \
  /nix/store/ywdmghiv6a6a5n2n8p3a7rlag8r4kjbi-python3.14-arelle-2.39.10 \
  /nix/store/vq97mh9byz9dw53cc6i688a38vwa0pdj-python3.14-prophet-1.3.0-dist \
  /nix/store/71gvd43qxzdzkn29c0asilampdvjmd7s-python3.14-holidays-0.107 \
  /nix/store/ibss5mx9lj2qspwr5am98h2djc2yxsxj-calcure-3.4-dist \
  /nix/store/j6libycxfsq622c89dc0b4fdqnsfc439-python3.14-lingva-5.0.7 \
  /nix/store/74cyq7hryjbi6jpgfqvqissgk1gnmha1-python3.14-lingva-5.0.7-dist
```
---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.arelle
- python313Packages.arelle-headless
- python314Packages.arelle-headless
- python314Packages.arelle

  :white_check_mark: 10 packages built:

- calcure
- python313Packages.holidays
- python313Packages.lingva
- arelle
- python314Packages.holidays
- python314Packages.lingva
- tests.home-assistant-components.holiday
- tests.home-assistant-components.workday
- python313Packages.prophet
- python314Packages.prophet

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python313Packages.arelle-headless
- python314Packages.arelle
- python314Packages.arelle-headless
- python313Packages.arelle

  :white_check_mark: 10 packages built:

- calcure
- python313Packages.holidays
- python313Packages.lingva
- arelle
- python314Packages.holidays
- python314Packages.lingva
- tests.home-assistant-components.holiday
- tests.home-assistant-components.workday
- python313Packages.prophet
- python314Packages.prophet

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python313Packages.arelle
- python313Packages.arelle-headless
- python314Packages.arelle
- python314Packages.arelle-headless

  :white_check_mark: 8 packages built:

- arelle
- calcure
- python313Packages.holidays
- python313Packages.lingva
- python313Packages.prophet
- python314Packages.holidays
- python314Packages.lingva
- python314Packages.prophet
