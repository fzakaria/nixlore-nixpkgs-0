From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ansible: 14.4.0 -> 14.6.0
Date: Thu, 22 Oct 2026 05:11:59 +0000
Message-ID: <573447.c6333268447@nixpkgs.nixlore.dev>
In-Reply-To: <573447@nixpkgs.nixlore.dev>
References: <573447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573447#issuecomment-6333268447
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 573447`
Commit: [`cbd04d2a683e36b49e9febc2b704f7136fe041de`](https://github.com/NixOS/nixpkgs/commit/cbd04d2a683e36b49e9febc2b704f7136fe041de) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cbd04d2a683e36b49e9febc2b704f7136fe041de..pull/573447/head))
Merge: [`76713de0edce014168d00b20631f122687fd9d17`](https://github.com/NixOS/nixpkgs/commit/76713de0edce014168d00b20631f122687fd9d17)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39425036912/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i7kxwaygfhxrhcsy6b4x0dfvlwjqi41q-python3.14-ansible-runner-2.4.3-dist \
  /nix/store/2by0k328k46m7kjm9npwn9gm2jhgvja4-python3.13-ansible-kernel-1.0.0-dist \
  /nix/store/wa3dmgwmk4lxz5m8sz0791h5s04ywgz5-python3.13-ansible-compat-26.10.0 \
  /nix/store/ai4mnvlbxkff8zcj61axb70cm5qb08az-python3.14-ansible-vault-4.1.0-dist \
  /nix/store/lagaklv74ahkd09wvc2g6w31bs4k99b8-python3.14-dynaconf-3.2.13 \
  /nix/store/w3nyqivvp0c7y18mxxvgwpi806fs57vl-python3.13-ansible-14.5.0-dist \
  /nix/store/flavpwqxn9f2h7p054vis0fkfmc2k0i9-python3.13-pyinfra-3.9.2 \
  /nix/store/r8izyyjnaixr7v1271r8ssmvnpwdz35j-python3.14-molecule-26.8.0-dist \
  /nix/store/jcbz3hjxivzcaikm8wv8023bjpk2x10h-python3.14-pyinfra-3.9.2-dist \
  /nix/store/7k3cglfbvlcaxacyxqv5f2a3mrcjg9dz-tft-cli-0.0.38 \
  /nix/store/d0h0nsv77pbj3k8j0iilhmx8w6mbkkmv-python3.14-ansible-core-2.21.4-dist \
  /nix/store/h5i5051q63w9yk6kng3biik2nap424il-python3.14-ansible-core-2.21.4-dist \
  /nix/store/znv34zz7qizdmpsjl8b1nws7yxj2viiv-python3.14-pytest-testinfra-10.2.2 \
  /nix/store/ab1iabs2yn5snbmkyg3k5r5vmlihf8mc-python3.13-pytest-ansible-26.6.0 \
  /nix/store/0dsq8265fnsqxp516z8ma1wzx9wnym8v-python3.14-pyinfra-3.9.2-dist \
  /nix/store/vfp3zp7vmvq0ab64dzjsxii7r83q3gpa-python3.13-ansible-vault-4.1.0-dist \
  /nix/store/s8qmxnqipcx1nls09hag9kdhnxiz7ljn-python3.13-molecule-26.8.0-dist \
  /nix/store/bxwpwjg3hgjijp8wgmmhjqi7ggrxb0yg-python3.14-ansible-runner-2.4.3 \
  /nix/store/wb5bh8539g65lsvnzmvya6d59yr0xh61-scap-security-guide-0.1.82 \
  /nix/store/51has6hk6q2jdvgc0h1plyaza17m8bnp-python3.14-pyinfra-3.9.2 \
  /nix/store/g41dhyxjpj32qkagskda36zdxczm5giw-python3.13-ansible-vault-4.1.0 \
  /nix/store/5d934mi6wd6d9rqm4vbipw24js9kxx9r-python3.13-dynaconf-3.2.13-dist \
  /nix/store/spxb9z0hsizawsfwdvd5bgvcv4k6mqxd-ansible-navigator-26.9.0-dist \
  /nix/store/qg4prm8kb49adn9h0sfxpyj5213vi9sg-python3.14-ansible-kernel-1.0.0-dist \
  /nix/store/3qivdwl2gr1912iy6blb04ksxnr0kq66-python3.13-pyinfra-3.9.2-dist \
  /nix/store/lqyp1lrm27s05p9j7460j43w88571wgc-python3.14-ansible-14.5.0 \
  /nix/store/ly5r7bxmaq4dhvs3c56hx080bvswx8zk-python3.13-ansible-runner-2.4.3 \
  /nix/store/rx8bhhj0d9d5b90c4jh3yjvsz9i7rmj2-ansible-doctor-8.4.3 \
  /nix/store/f30irv64ssglrl8b7gw8ipcjz8jg27qx-tft-cli-0.0.38-dist \
  /nix/store/kac0c7afjq4dj0ijzw2026dfq9876hsw-python3.14-pytest-ansible-26.6.0-dist \
  /nix/store/d3nqcylml0bmx37swjs9hrc1ja4hm544-python3.14-ansible-vault-4.1.0 \
  /nix/store/s383c29mvh21i0vn57ylk0wprrv0d2pw-python3.14-ansible-core-2.21.4 \
  /nix/store/kz19nlmk74wg2sr0k6rnds7fazds7sqy-python3.14-molecule-26.8.0 \
  /nix/store/426hvfnz6rf5fwk9v3ff7w4g4dlf3g7k-python3.14-ansible-kernel-1.0.0 \
  /nix/store/v354zz83c54h603s17chp2y2s2klqsd7-python3.14-pyinfra-3.9.2 \
  /nix/store/mly3x5rksy3kc0lciihfhcdmd7yzdss9-ansible-lint-25.8.2 \
  /nix/store/3sv4vzv94r0w68z91ypi9z686i6ijkfb-python3.13-pytest-testinfra-10.2.2 \
  /nix/store/3rrk1bvw38sbs5dvq2q177a47gmnq5wc-python3.14-pytest-testinfra-10.2.2-dist \
  /nix/store/xi0mh1sqs1szcvbwidficnhvwmvyihm9-python3.13-pytest-ansible-26.6.0-dist \
  /nix/store/gp0fkkviazcx2qwdqgzb3i68mf8mkn1a-python3.14-molecule-26.8.0 \
  /nix/store/mr2gqxwvynqmikg11qwi6mnbrgzs4ws0-python3.13-ansible-core-2.21.4-dist \
  /nix/store/s4ninz20qyc7hjrrir0lqz0dw2x51zcg-python3.14-pytest-ansible-26.6.0 \
  /nix/store/d84pjrmddy4cidzf8m1b5r30ig7x73na-python3.13-ansible-runner-2.4.3-dist \
  /nix/store/p4siz18dhacnlhvqa7ar80jy2jb3i105-python3.14-ansible-14.5.0-dist \
  /nix/store/df7qqf4y5hpjqkmr04a8207ljan8bml7-python3.14-ansible-core-2.21.4 \
  /nix/store/7sb1wvqhda42dk3gp4kqlwfda6l9dqgx-python3.13-ansible-kernel-1.0.0 \
  /nix/store/dfqn0f0g07lfj50d98r4cdhnc90gkjs1-ansible-lint-25.8.2-dist \
  /nix/store/w422y3hmadjsbib17flr1sgnppl85qwk-python3.13-pytest-testinfra-10.2.2-dist \
  /nix/store/p55fihxxr7qkvgbfm5ixbdglbgzzmsia-python3.14-dynaconf-3.2.13-dist \
  /nix/store/qh0036zd75d979c08yjpkypff6awqbm0-python3.14-molecule-26.8.0-dist \
  /nix/store/9zpgpavcr8y4k5m2cmmyzkva9xspjcjn-python3.13-ansible-compat-26.10.0-dist \
  /nix/store/29dcqbszc42skdfmwxfia6b07p0dd3cp-python3.13-ansible-core-2.21.4 \
  /nix/store/kxzf7lj4h37mlf7j0m967g47s13bm579-python3.13-dynaconf-3.2.13 \
  /nix/store/j1027rksfnbdq3ifd430zag9izp5a2z2-python3.14-ansible-compat-26.10.0-dist \
  /nix/store/si8c0yr58nrmaywsrm9rxaspwlcxixff-python3.14-ansible-compat-26.10.0 \
  /nix/store/zv1rj0dfyds9lac24j8cj2rvb98rr9lf-ansible-navigator-26.9.0 \
  /nix/store/27c107app7c47a16k718k5494biic4zl-ansible-doctor-8.4.3-dist \
  /nix/store/wdywx6birlyzwwvql0nmi051rq0si0hn-python3.13-ansible-14.5.0 \
  /nix/store/fh3qc5s79dz9w96zll1j271a9jh369mr-python3.13-molecule-26.8.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ahwidapfcxv16524ay6hh6f0xwxmpjcj-python3.14-ansible-compat-26.10.0-dist \
  /nix/store/wfrg5pw1q2d8fzh54lwmvw4yqwiclmrx-python3.13-ansible-core-2.21.4-dist \
  /nix/store/rwrf8ggcwnwl5l2idzy7vrw4c2w8mr9m-python3.14-dynaconf-3.2.13-dist \
  /nix/store/g37wv9wjxyhxn2il6zi608kxn8655x6i-ansible-navigator-26.9.0 \
  /nix/store/9p0psyn5qxxj5yh0dszizrsndfjcyykh-ansible-doctor-8.4.3 \
  /nix/store/k28n65w0jf5sbq7i7xaarmnvfnpy9vah-python3.13-pytest-ansible-26.6.0 \
  /nix/store/5n7z3mfyh4kwh1lq8kisn9z66fdbniqj-python3.14-ansible-14.5.0-dist \
  /nix/store/jzib7vavyvfsznljr20qgb1yhhl5491v-python3.14-ansible-kernel-1.0.0 \
  /nix/store/79rzcp2zcsxlm6g4jnv3wqmsf2r19jca-python3.13-ansible-core-2.21.4 \
  /nix/store/c3zqgf48l1njiizqa2s8gb31z37w86jn-python3.13-ansible-runner-2.4.3 \
  /nix/store/vdaxsc9p8q9k04j6h11qny7yzf8idiic-python3.14-dynaconf-3.2.13 \
  /nix/store/z0030l2iyyh2jz3amzz32zv185qnygb8-python3.14-pytest-ansible-26.6.0-dist \
  /nix/store/kxx0qxiipzb6j5fizx6lcsfdilqlfhfz-python3.13-pytest-ansible-26.6.0-dist \
  /nix/store/08jlcs73wjkvb9mmsiym7z4ivcwpi83a-python3.14-pyinfra-3.9.2 \
  /nix/store/dlj1wsf3my77bwwazdklx8lxx6lx43r4-python3.14-ansible-compat-26.10.0 \
  /nix/store/kxsl5rh8hsdrn5j5ddciv8q09p28vikf-python3.13-dynaconf-3.2.13 \
  /nix/store/jb4d2nr84plxpbgpdf7arr22a2mis7hn-python3.13-ansible-compat-26.10.0 \
  /nix/store/9077pfdws8qpdcrbn34fv1sazk3lbirk-python3.13-molecule-26.8.0-dist \
  /nix/store/wy039n6gv3cgx9qh82dig7wrync3baq2-python3.14-ansible-vault-4.1.0-dist \
  /nix/store/bzrkmvi92dxpzj5q6vf62snpdccnh75l-python3.13-pyinfra-3.9.2-dist \
  /nix/store/cm7vpix7q7jwf69r34ckafb5kn61nbls-python3.14-molecule-26.8.0-dist \
  /nix/store/pbcfgrvqj5gn5ypvw0ddy793f0k1kc7c-python3.14-pytest-testinfra-10.2.2 \
  /nix/store/h2crms47g6gbfh97hs1wd4lkyy3q8r8m-python3.13-pyinfra-3.9.2 \
  /nix/store/mb3dpq4p14y8av6b0pikxm9nbamscsiw-tft-cli-0.0.38-dist \
  /nix/store/dxrbqac9lxwgz8a4rc4k46vmjdm1y83i-ansible-navigator-26.9.0-dist \
  /nix/store/qhr1r8qwa6ljjx8lzli55xpvdb1qxd1f-python3.14-pyinfra-3.9.2-dist \
  /nix/store/wmq3al2ygwp5kb1q9ca5d91w94pdqkkc-python3.13-ansible-runner-2.4.3-dist \
  /nix/store/5n8xisjn3hnrynblwx31j4ck7w1alwq5-python3.14-ansible-14.5.0 \
  /nix/store/g58v0v8j1vxwj1ad3rznir0l1k35lj8j-python3.13-ansible-kernel-1.0.0 \
  /nix/store/q8q562vjq6jjd05q65vrv46vcy6rhjpm-python3.14-molecule-26.8.0-dist \
  /nix/store/a1m76g4jm0dkabdapasc67kp1l4m0dds-python3.14-pyinfra-3.9.2 \
  /nix/store/a0f2w86sglhvw7xl9vfk55pq7sf4qwxc-python3.14-ansible-core-2.21.4 \
  /nix/store/5nwsjf1v4r74j1dpks3f6ipckgccdm0b-scap-security-guide-0.1.82 \
  /nix/store/n2mc1dg3gbbnvm7kzwxl8nvs5gw70jn5-python3.13-pytest-testinfra-10.2.2 \
  /nix/store/xn6hbvw3xdl6yrm3vh4iil83h50h56w4-python3.13-ansible-14.5.0-dist \
  /nix/store/fibi7rgrmfkrlymx219k6c5lryiza96d-python3.14-ansible-core-2.21.4 \
  /nix/store/syrjlz2a75b141qq2sibl94h25xn1sm6-python3.14-ansible-runner-2.4.3 \
  /nix/store/padlv441716m72vyl4lxpscnpyn3aklm-python3.13-ansible-vault-4.1.0-dist \
  /nix/store/wjkysg2fnz1w64nfl55a6ziq83hg4krx-python3.13-ansible-kernel-1.0.0-dist \
  /nix/store/2n1yzjhfhcr73dw39adpb6hr3l89bdzf-python3.14-pytest-ansible-26.6.0 \
  /nix/store/jynpfs2y7raggdmmw3v20kjmw9dcv6n8-python3.14-molecule-26.8.0 \
  /nix/store/4scj4vj82q6iqb8319hy99j3qjwcdi6q-python3.14-ansible-core-2.21.4-dist \
  /nix/store/bgszph6dw90yb9chcpc17qf3cy97012s-ansible-doctor-8.4.3-dist \
  /nix/store/5ajd957zr9akc7dhfbshk4bg9khxjp75-python3.14-molecule-26.8.0 \
  /nix/store/cpwa9ph40sj1ng39dk93kd7klihzhrad-ansible-lint-25.8.2 \
  /nix/store/sz1kh3kbvr149cx67am4nd5svfnhyvpl-python3.13-ansible-vault-4.1.0 \
  /nix/store/bmpv0a6prxmmidf5la6jmbw25r7azc9p-python3.13-ansible-compat-26.10.0-dist \
  /nix/store/338ff2ggi7z2611v9069b76n07fg8i93-python3.14-ansible-kernel-1.0.0-dist \
  /nix/store/2b4bkgfkwv7rjxz232zlkbv7av4aj23v-python3.14-ansible-runner-2.4.3-dist \
  /nix/store/hz4cl9j4p9nn1dfxkn138mwm0j20k02p-python3.13-molecule-26.8.0 \
  /nix/store/6gs4ay3ig9bjg7fjw6p2k00gjjsscm5x-python3.14-ansible-core-2.21.4-dist \
  /nix/store/7f3pd281ignlkah3asv4816vgp7a3vz9-python3.13-ansible-14.5.0 \
  /nix/store/kci5sjkfrhh0h5bm377wrmzdfpi39jii-python3.14-pytest-testinfra-10.2.2-dist \
  /nix/store/9nahh5zcr8y8hy08w8jhv096wk64m9ch-python3.13-pytest-testinfra-10.2.2-dist \
  /nix/store/7ng0s1i9ggaz6wf6n2g8fzcn2c7bpxav-python3.14-pyinfra-3.9.2-dist \
  /nix/store/q3dfxyfh6011rwy3x4x8h78899zibhpg-tft-cli-0.0.38 \
  /nix/store/98fqgy05i0fdh8a03fv7z4jax3zywhki-ansible-lint-25.8.2-dist \
  /nix/store/ks35g1hwdavlgd2a3291hwvkj5a5ijk1-python3.13-dynaconf-3.2.13-dist \
  /nix/store/zpcdc91hj9zka1bk4bmnrh0l8qyrpk8w-python3.14-ansible-vault-4.1.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lyl5pisv99nmb4vq0nqylglrf7skdfi5-python3.14-molecule-26.8.0 \
  /nix/store/c8h5pafyqbzwhw3kgxya92xkgvc6r4sq-tft-cli-0.0.38 \
  /nix/store/nlqlfy3rybc0zgdaapair2k0whbnd2ld-python3.14-pytest-testinfra-10.2.2 \
  /nix/store/ywm6z4dnfpqksynyq97jgjdyrnrd7zab-python3.13-ansible-kernel-1.0.0-dist \
  /nix/store/2fgvip4si18ss7gpm7nn4p03kfpab6nn-python3.14-ansible-compat-26.10.0-dist \
  /nix/store/af5ywl2kyy8ciaaapxa00pxqr9q456jx-python3.13-pyinfra-3.9.2 \
  /nix/store/krnvbhwgdnvq2lcnk276db19vcpznspa-python3.14-ansible-14.5.0-dist \
  /nix/store/qkqalaknsms3ybg0z94hjkmqdh516aqq-python3.14-ansible-core-2.21.4 \
  /nix/store/2531qh3vvqxgfqaw3r2sw86y2d0md0im-python3.14-dynaconf-3.2.13-dist \
  /nix/store/zvnyc614xp4m3c0pc35jasbq988ccf4w-python3.13-dynaconf-3.2.13-dist \
  /nix/store/n37j3ipg6zrcz302imx2vf308b7h9lri-python3.13-pytest-testinfra-10.2.2-dist \
  /nix/store/sj7zvazcpaz6wihzs2lzvwk0pnmzlmjh-ansible-lint-25.8.2 \
  /nix/store/sls77gljkra6zn0x14k4hsqp10rs3p6i-python3.13-ansible-kernel-1.0.0 \
  /nix/store/y7nyp6zfi9f7dp0whhwa0m89xqp2ngm8-python3.14-molecule-26.8.0-dist \
  /nix/store/g1d636by1g2bn3q63hd2zg1fxxjjr1i1-python3.14-pyinfra-3.9.2 \
  /nix/store/39y9zj91hgs4qnajczhm9cb39dzw079a-python3.13-ansible-runner-2.4.3 \
  /nix/store/nis039zdqvdzjcrm2v5pk4a7qcg1aixm-python3.14-pyinfra-3.9.2-dist \
  /nix/store/i9l68w0p3vyg3z6d3fdbfj39zva7gspf-python3.14-dynaconf-3.2.13 \
  /nix/store/x3vkax2ycdpdcjlh9mh9j6j2askaqwl0-python3.14-ansible-runner-2.4.3 \
  /nix/store/ycqgvccbbws5m3p4snfkzil8vk6grn8a-python3.14-molecule-26.8.0-dist \
  /nix/store/882spjlar436qp0iqw8g6c2z7qgv1kvl-python3.14-pyinfra-3.9.2 \
  /nix/store/dnklmxc68kvdpr80nz8hzh5z38i0pxa1-python3.13-molecule-26.8.0-dist \
  /nix/store/shw56qwfiqx63r6m8xcz07xc79qzzmk6-python3.13-pytest-testinfra-10.2.2 \
  /nix/store/y3vfqclsi4d1d5lwd3d2z7nsx994b7na-python3.14-ansible-kernel-1.0.0 \
  /nix/store/vdnhdynx2624pw5azyv53w1ldxa6xv2a-python3.13-ansible-runner-2.4.3-dist \
  /nix/store/62fcprpc9ixab9maha8q43f8db652xx8-ansible-navigator-26.9.0 \
  /nix/store/xsagvxqqq5kykm9izgskk6798l66bjsj-python3.14-pytest-testinfra-10.2.2-dist \
  /nix/store/wxpyrpzkzcm8dk50b5x6lb4paiwyp87i-python3.13-pytest-ansible-26.6.0-dist \
  /nix/store/skvh0k9gqmsy1z8w4l4n8pis58d04xdw-python3.13-pyinfra-3.9.2-dist \
  /nix/store/zg2jvkf6am7bqr41495j9zwahd5my9x1-tft-cli-0.0.38-dist \
  /nix/store/5jjjfhl70dkkvhg9wdr5aa8yxg52a3jn-python3.13-ansible-core-2.21.4-dist \
  /nix/store/94r16jdi4y86gaih50jiykffvan4pvx0-python3.14-molecule-26.8.0 \
  /nix/store/yjyb6a9xnj84974ssh8vj8f0bkncn10j-python3.14-ansible-vault-4.1.0 \
  /nix/store/0hgpbjwiggbs77szkd2nh7kyjij3rp4k-python3.13-ansible-vault-4.1.0 \
  /nix/store/q5clwkkxclkxas2k3v51xh6pgag57mrh-python3.13-molecule-26.8.0 \
  /nix/store/7ld589h915c6nfwgzfsdllw53sqrb08x-python3.14-ansible-kernel-1.0.0-dist \
  /nix/store/v7zlji2qgk0kbij7fkkc9s38mcbgkd1b-ansible-doctor-8.4.3 \
  /nix/store/kdgag0dq50d64v9nx4ppa0gkmnp2haq7-python3.13-ansible-compat-26.10.0-dist \
  /nix/store/5rs05di98r4mja36bpljl6zcrc6qs07r-python3.14-pyinfra-3.9.2-dist \
  /nix/store/kzgsg698gp1vncj3fq9qwki6i6yg92pj-python3.13-ansible-14.5.0 \
  /nix/store/5bfw9drqaxcl48x9bd7iw9l4m6w6lqvg-python3.13-ansible-compat-26.10.0 \
  /nix/store/9w0617ff3bizilcfsmym5d1dqkrm13g3-python3.14-ansible-vault-4.1.0-dist \
  /nix/store/4x7s153skn3b0gf49237nd6kr5pxan3b-python3.14-ansible-runner-2.4.3-dist \
  /nix/store/i36vdcx0zdc77zl8hccsxbvbbyca63pc-python3.13-ansible-14.5.0-dist \
  /nix/store/zbyvndx3csfnkajnnqhdsdn9bachz0ls-python3.14-pytest-ansible-26.6.0-dist \
  /nix/store/h68y0d8rcqmv1wsfkkfhqzanp61n3qmv-ansible-lint-25.8.2-dist \
  /nix/store/0y8n67y0lgnzhz585v9bvhb6wsn1zj83-python3.14-ansible-compat-26.10.0 \
  /nix/store/j6xw1is69ny97pkkkld5blbn1bxw2fq6-python3.13-ansible-vault-4.1.0-dist \
  /nix/store/271jsi3jrkxh3ppkidxq48bgprbs4z39-ansible-navigator-26.9.0-dist \
  /nix/store/ysvin26j7h31r5xmrpkwxhms6h41l2yp-python3.14-ansible-core-2.21.4 \
  /nix/store/9iqhvj90yi8xl0vla6vgw4dbrg9ybbnx-python3.13-ansible-core-2.21.4 \
  /nix/store/m68883fpzxya5ka6ci8afz1v4fh05byr-python3.13-pytest-ansible-26.6.0 \
  /nix/store/dsn002a5gxlzzr41rcxbk93yzyb9zwg8-python3.14-ansible-core-2.21.4-dist \
  /nix/store/rrfrxvl1bz7cmld5l0xf519nmbnrjl4x-ansible-doctor-8.4.3-dist \
  /nix/store/db846nn77skq2yjgicbkr8mc07ng09kc-python3.14-pytest-ansible-26.6.0 \
  /nix/store/kpvls31bzjb3vsghncl1n3dqdizhqrka-python3.13-dynaconf-3.2.13 \
  /nix/store/q24p2lmcjjc2w9c861xqkpjsbrxkffc4-python3.14-ansible-core-2.21.4-dist \
  /nix/store/3ikicrxipnq4p6nbcdym4q2q3vrr160z-python3.14-ansible-14.5.0
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- bbot

  :white_check_mark: 30 packages built:

- ansible
- ansible-lint
- ansible-doctor
- molecule
- pyinfra
- python313Packages.ansible
- python313Packages.ansible-core
- python313Packages.ansible-compat
- python313Packages.ansible-runner
- python313Packages.ansible-vault
- python313Packages.dynaconf
- python313Packages.molecule
- python313Packages.pyinfra
- python313Packages.pytest-ansible
- python313Packages.pytest-testinfra
- python314Packages.ansible
- python314Packages.ansible-compat
- python314Packages.ansible-core
- ansible-navigator
- python314Packages.ansible-runner
- python314Packages.ansible-vault
- python314Packages.dynaconf
- python314Packages.molecule
- python314Packages.pyinfra
- python314Packages.pytest-ansible
- python314Packages.pytest-testinfra
- python313Packages.ansible-kernel
- tft-cli
- python314Packages.ansible-kernel
- scap-security-guide

---
### `aarch64-linux`

  :x: 1 package failed to build:

- bbot

  :white_check_mark: 30 packages built:

- ansible
- ansible-lint
- ansible-doctor
- molecule
- pyinfra
- python313Packages.ansible
- python313Packages.ansible-core
- python313Packages.ansible-compat
- python313Packages.ansible-runner
- python313Packages.ansible-vault
- python313Packages.dynaconf
- python313Packages.molecule
- python313Packages.pyinfra
- python313Packages.pytest-ansible
- python313Packages.pytest-testinfra
- python314Packages.ansible
- python314Packages.ansible-compat
- python314Packages.ansible-core
- ansible-navigator
- python314Packages.ansible-runner
- python314Packages.ansible-vault
- python314Packages.dynaconf
- python314Packages.molecule
- python314Packages.pyinfra
- python314Packages.pytest-ansible
- python314Packages.pytest-testinfra
- python314Packages.ansible-kernel
- tft-cli
- python313Packages.ansible-kernel
- scap-security-guide

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- bbot

  :white_check_mark: 29 packages built:

- ansible
- ansible-doctor
- ansible-lint
- ansible-navigator
- molecule
- pyinfra
- python313Packages.ansible
- python313Packages.ansible-compat
- python313Packages.ansible-core
- python313Packages.ansible-kernel
- python313Packages.ansible-runner
- python313Packages.ansible-vault
- python313Packages.dynaconf
- python313Packages.molecule
- python313Packages.pyinfra
- python313Packages.pytest-ansible
- python313Packages.pytest-testinfra
- python314Packages.ansible
- python314Packages.ansible-compat
- python314Packages.ansible-core
- python314Packages.ansible-kernel
- python314Packages.ansible-runner
- python314Packages.ansible-vault
- python314Packages.dynaconf
- python314Packages.molecule
- python314Packages.pyinfra
- python314Packages.pytest-ansible
- python314Packages.pytest-testinfra
- tft-cli
