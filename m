From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.modbus-connection: 4.12.4 -> 4.12.7
Date: Wed, 11 Nov 2026 11:43:53 +0000
Message-ID: <584715.c6794899452@nixpkgs.nixlore.dev>
In-Reply-To: <584715@nixpkgs.nixlore.dev>
References: <584715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584715#issuecomment-6794899452
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 584715`
Commit: [`7a6f31fb1f727c1d1e52c3169c01eae4ef392f84`](https://github.com/NixOS/nixpkgs/commit/7a6f31fb1f727c1d1e52c3169c01eae4ef392f84) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7a6f31fb1f727c1d1e52c3169c01eae4ef392f84..pull/584715/head))
Merge: [`a2baa0387ef119066e87ee57c42c76441982255b`](https://github.com/NixOS/nixpkgs/commit/a2baa0387ef119066e87ee57c42c76441982255b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43013517298/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hjlda9yiz70dbrz2lkixgdddhfl4ng5f-python3.14-sofar-modbus-0.18.0 \
  /nix/store/4hqhzb2m0f3bjdscpa8wq23d2h2jkn3y-python3.14-flexit-modbus-0.1.0-dist \
  /nix/store/4vs4pwb6ibkbl1ynp86xkr6bc87yih35-python3.14-pystiebeleltron-0.9.2-dist \
  /nix/store/6rj9k59n4xx8r2bvk6zhlm9nqiws9i0r-python3.13-pysma-1.1.10 \
  /nix/store/7msv1qpz6a1cf3537sshalxw4k8jnyfl-python3.13-modbus-connection-4.12.7 \
  /nix/store/21mf17a1b52ymgvsj50p9wrd72ijaqyi-homeassistant-test-modbus-2026.10.4 \
  /nix/store/l09mhl3qls4r25ww3m3iak1v1li41xnn-python3.14-kaco-modbus-1.1.0 \
  /nix/store/2q1g8zmmam6azx23zfxfc70bvi89ik9x-python3.14-solaredged-0.5.0 \
  /nix/store/dgms212qmg42ls60s0fwjmpnxph7vyqd-python3.14-solaredged-0.5.0-dist \
  /nix/store/2sgrzxchf29wip7a7kzww6q50yihi2bd-python3.13-kaco-modbus-1.1.0 \
  /nix/store/5ik7s99fpmwig80rszy8ga6m95pck858-python3.13-kaco-modbus-1.1.0-dist \
  /nix/store/kk5j69rl16kfm5b6giair1x7rvck6mdr-python3.14-kaco-modbus-1.1.0-dist \
  /nix/store/47z1c1yh017dvd4nf9q19hmlc3p0xjn9-python3.14-flexit-modbus-0.1.0 \
  /nix/store/6knxz586qwismpmyiw5nsvqgljwcsxwm-python3.13-fronius-modbus-0.2.0-dist \
  /nix/store/lnjlyzc08f989wy9qhs5qlf6gqv2g9aa-homeassistant-test-sma-2026.10.4 \
  /nix/store/dmbf0imfib8iy3n224pqi88lqnb0b9cr-python3.13-sofar-modbus-0.18.0-dist \
  /nix/store/p0h7c4h6n9wppa1la90fkmbpj01n87lj-python3.13-solaredged-0.5.0-dist \
  /nix/store/8a49pi16f0b7nkjf35qvxdkbc1v05435-python3.14-modbus-connection-4.12.7-dist \
  /nix/store/f0n40cmdv973nbgb9v8cv593qc0dlyds-python3.13-pystiebeleltron-0.9.2 \
  /nix/store/6npvpldqwfk059c4347yjy8hiqi705hx-python3.13-modbus-connection-4.12.7-dist \
  /nix/store/051s0g2i05iswvirwy28c7vs7kw4bxfg-python3.14-Pho3niX90-solis_modbus-4.4.0 \
  /nix/store/s72yv1xg0xbwmfhi24h9acp7h2kx7k8r-python3.13-sofar-modbus-0.18.0 \
  /nix/store/5g3k861cdyqs5cqbvrjv118a4r3jmv8m-homeassistant-test-stiebel_eltron-2026.10.4 \
  /nix/store/h4slq8v9xpyk68ry6in3179aznkqzgih-python3.13-pysma-1.1.10-dist \
  /nix/store/s6m8sr7ny77ss26phlgj6ccfzp7gga5b-homeassistant-test-kaco_modbus-2026.10.4 \
  /nix/store/j418pd1czzvlvxv6g2pqi0gydkf32f88-python3.14-sofar-modbus-0.18.0-dist \
  /nix/store/h53kq9423x9nhacp0chvmk29s2k7yc5m-python3.14-fronius-modbus-0.2.0-dist \
  /nix/store/66g5yr7chhwzvh47djq16sxvrzr93r3r-python3.14-fronius-modbus-0.2.0 \
  /nix/store/7fd2lffdkc896m5v6h7mscfq8xsd2gkd-python3.14-modbus-connection-4.12.7 \
  /nix/store/v2phvsmv37kz9fnnwkbj94c96ijv3a29-homeassistant-test-fronius-2026.10.4 \
  /nix/store/q7s9w663hhr10k7ll27ff156cjw2p32s-python3.13-flexit-modbus-0.1.0-dist \
  /nix/store/2kgk09vwf4dmcsjg16xr2f4dslh1l61d-python3.14-pystiebeleltron-0.9.2 \
  /nix/store/vj4cpfs5knbmib7z8frknldh4i1d9qx6-python3.13-flexit-modbus-0.1.0 \
  /nix/store/s1s4y3kfpvmv97s1mfzlvyxj34i2qvi3-python3.13-solaredged-0.5.0 \
  /nix/store/1h4l5gx1i08aawaf449w7hcww7hyznla-python3.13-pystiebeleltron-0.9.2-dist \
  /nix/store/ym7gcrpsjsr55k0f83iyxrcr8bk7l8mk-homeassistant-test-flexit-2026.10.4 \
  /nix/store/yrmrjpwv35kar8bncfrzxpbhql7mn575-homeassistant-test-sofar-2026.10.4 \
  /nix/store/7jg98s7f6hzlks5nb49dpj8byw6c0pai-python3.14-pysma-1.1.10 \
  /nix/store/75skm0z6nsgh0g7hczmgs6xrviz69x69-python3.13-fronius-modbus-0.2.0 \
  /nix/store/mlxlvsbbw29caap63jjnf9p0aqj4kxha-python3.14-pysma-1.1.10-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m99g9gs6lx0wxycbhlrpk1ay4agwpsv8-homeassistant-test-flexit-2026.10.4 \
  /nix/store/rm2lxfnk3c3mw8sz7m3hn07a0yn4rhji-python3.14-kaco-modbus-1.1.0-dist \
  /nix/store/hghflk3syrkz7xq008kfwrwqijmszc6d-python3.13-sofar-modbus-0.18.0 \
  /nix/store/2g8q4hvp0xz1qc4lz4jhjq2iarg3knsn-python3.14-sofar-modbus-0.18.0 \
  /nix/store/xka7fyz8sxwnaw1f5vpb8mv23nqbr7lh-python3.13-flexit-modbus-0.1.0 \
  /nix/store/4kd0kifyc82vl9fvv1cbgz26520v6d0p-homeassistant-test-sma-2026.10.4 \
  /nix/store/qvfqj24br98bvfbqcf466pwz847zjs87-python3.13-kaco-modbus-1.1.0 \
  /nix/store/773h3pfz1lm7lqw9qp43szcv366wsp50-python3.14-sofar-modbus-0.18.0-dist \
  /nix/store/qxfrfzkrba0vdfgjxw867jc0v3ssakx9-python3.14-flexit-modbus-0.1.0-dist \
  /nix/store/d363d0a0iy7ky3ac45wa996l0m3im278-python3.13-solaredged-0.5.0 \
  /nix/store/y8k49saw21yibmv5dh1s6s5lzzrswbgg-python3.14-solaredged-0.5.0-dist \
  /nix/store/bmjmp7bh7x4cy8qdmx3xzind7mmg4jwl-python3.14-modbus-connection-4.12.7-dist \
  /nix/store/yj3kfyxqibbbrz3rlanz52jm9dj6fdga-python3.13-flexit-modbus-0.1.0-dist \
  /nix/store/7j6cp16ls3cl324pg94gjgflc15c1jxv-homeassistant-test-modbus-2026.10.4 \
  /nix/store/ynz2jsw1qw5yip2hdh0q878d6z2lpl5g-python3.13-pysma-1.1.10-dist \
  /nix/store/jzbc7zf3a9zzwnnza56gsj0170ymxsx4-python3.13-modbus-connection-4.12.7-dist \
  /nix/store/1r0rf7bf32dq2853l0amdchmc128p43p-homeassistant-test-kaco_modbus-2026.10.4 \
  /nix/store/lfaa2zdcxzi29jg58a6pl2z83x3w6w8y-python3.13-fronius-modbus-0.2.0 \
  /nix/store/gfdyry47wh8y4pq35811g3pfbx9ys4fq-python3.14-flexit-modbus-0.1.0 \
  /nix/store/3819wd49a7hjvl3dcma7ils862s0w4lf-python3.14-pystiebeleltron-0.9.2-dist \
  /nix/store/0sbn2gzqpmarcsf43axdyqzgx90qbrv1-python3.14-pysma-1.1.10-dist \
  /nix/store/qs3r351d67ksmr50q5wddmzmgiz49qdh-python3.13-kaco-modbus-1.1.0-dist \
  /nix/store/dbwal8f7yk593xldgjdwq0bq8qgi2qqg-python3.14-fronius-modbus-0.2.0 \
  /nix/store/vs17bjsvg1fzvx7bkcyb4j6gdzrzd5d6-python3.14-fronius-modbus-0.2.0-dist \
  /nix/store/12xrqypjz91h0wa5h2z9n4kjvvxl2pva-python3.14-Pho3niX90-solis_modbus-4.4.0 \
  /nix/store/j5bi79pyqdkv2lzml03y49gbgfzl4qva-python3.13-fronius-modbus-0.2.0-dist \
  /nix/store/k7g3c77q1884aq7wmcyk39mfswhny9yk-homeassistant-test-stiebel_eltron-2026.10.4 \
  /nix/store/2jmwn01b631kvrqmbrfysic3ijn5z7bv-homeassistant-test-fronius-2026.10.4 \
  /nix/store/8cv2s9dazrgkl4r8j55baysgldnx2207-python3.14-pysma-1.1.10 \
  /nix/store/92ig6bailq6m63nd2lsk9w80gh69q4yi-python3.14-solaredged-0.5.0 \
  /nix/store/9cfqnqkqbjz1z0jqwm0qq8r5f919cxrc-python3.13-pysma-1.1.10 \
  /nix/store/h0rg9ycwjmwnshja7vh2ixmm7pg50q3v-python3.13-sofar-modbus-0.18.0-dist \
  /nix/store/ix36c3sirh2bwa1pk7h5sgiy88qddf0f-python3.14-pystiebeleltron-0.9.2 \
  /nix/store/59lq2m8v81rxav0v0cdchxysvqvh1j8a-python3.13-modbus-connection-4.12.7 \
  /nix/store/wvn6c6ci250f0km5a7kyvkv8ccvnxdv0-python3.14-kaco-modbus-1.1.0 \
  /nix/store/9aav20ryfs7ry892pxaah5ndrkk1bawl-python3.14-modbus-connection-4.12.7 \
  /nix/store/5cp07vwin6m7fi3ljsx3dyjs41qb2qvh-python3.13-pystiebeleltron-0.9.2 \
  /nix/store/2mdgpfq2w5hwyvg61jinln52718csiym-python3.13-solaredged-0.5.0-dist \
  /nix/store/bvam6rwwcz0mgb4lfy2fqbiy1qn13myw-homeassistant-test-sofar-2026.10.4 \
  /nix/store/8gh6vlcdrqskhq6ahm7sajl7ni5cwbjv-python3.13-pystiebeleltron-0.9.2-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.solaredge_modbus

  :white_check_mark: 24 packages built:

- python313Packages.fronius-modbus
- python313Packages.kaco-modbus
- python313Packages.modbus-connection
- python313Packages.flexit-modbus
- python313Packages.pystiebeleltron
- python313Packages.sofar-modbus
- python313Packages.pysma
- python313Packages.solaredged
- python314Packages.flexit-modbus
- python314Packages.kaco-modbus
- python314Packages.modbus-connection
- python314Packages.fronius-modbus
- python314Packages.pystiebeleltron
- python314Packages.sofar-modbus
- python314Packages.solaredged
- python314Packages.pysma
- tests.home-assistant-components.fronius
- tests.home-assistant-components.kaco_modbus
- tests.home-assistant-components.modbus
- tests.home-assistant-components.sma
- tests.home-assistant-components.sofar
- tests.home-assistant-components.flexit
- home-assistant-custom-components.solis_modbus
- tests.home-assistant-components.stiebel_eltron

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.solaredge_modbus

  :white_check_mark: 24 packages built:

- python313Packages.fronius-modbus
- python313Packages.kaco-modbus
- python313Packages.modbus-connection
- python313Packages.pysma
- python313Packages.pystiebeleltron
- python313Packages.sofar-modbus
- python313Packages.solaredged
- python313Packages.flexit-modbus
- python314Packages.flexit-modbus
- python314Packages.fronius-modbus
- python314Packages.modbus-connection
- python314Packages.kaco-modbus
- python314Packages.pystiebeleltron
- python314Packages.sofar-modbus
- python314Packages.solaredged
- python314Packages.pysma
- tests.home-assistant-components.fronius
- tests.home-assistant-components.kaco_modbus
- tests.home-assistant-components.modbus
- tests.home-assistant-components.sma
- tests.home-assistant-components.sofar
- tests.home-assistant-components.stiebel_eltron
- tests.home-assistant-components.flexit
- home-assistant-custom-components.solis_modbus
