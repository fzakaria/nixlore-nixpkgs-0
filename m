From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inotify-tools: 4.26.287 -> 4.26.291
Date: Mon, 30 Nov 2026 00:55:52 +0000
Message-ID: <595251.c7265697829@nixpkgs.nixlore.dev>
In-Reply-To: <595251@nixpkgs.nixlore.dev>
References: <595251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595251#issuecomment-7265697829
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595251`
Commit: [`b4a1cbe281ec0df12f7859a449e928bdd27f9e47`](https://github.com/NixOS/nixpkgs/commit/b4a1cbe281ec0df12f7859a449e928bdd27f9e47) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b4a1cbe281ec0df12f7859a449e928bdd27f9e47..pull/595251/head))
Merge: [`a4c5eacceb39a8e7f6545224e2482a7a798b8643`](https://github.com/NixOS/nixpkgs/commit/a4c5eacceb39a8e7f6545224e2482a7a798b8643)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46324609883/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/54rhgmjvhypxizr4xsy321by17qczgf5-dovecot-pigeonhole-2.4.5 \
  /nix/store/b4pyxwf7phjacv0jxl0rawic25ds75a4-inotify-tools-4.26.291 \
  /nix/store/0f3q69qn26a3875mfpw8xcdpbzfzgm18-dovecot-2.3.21.1 \
  /nix/store/w3gx7j70rhyhcdkz1ng0da100dys55ng-transmission-4.1.4-apparmor \
  /nix/store/6wjwgf4vv47s5f0hp49v4bq22n5pr76f-lomiri-session-0.4 \
  /nix/store/l21v6fgyf4ic7c7pvm4m8fzrnry9fwg3-gerbera-3.3.0 \
  /nix/store/a9pq3bjvswgg3d5rn4vxzqjk70jr1hfs-transmission-4.1.4-apparmor \
  /nix/store/405pqcmdl74w2bflpg8v8cx6c52n2krc-expressvpn-3.52.0.2 \
  /nix/store/1f789l6wfnip5n4y0i5cvgs33bvkjrmr-gitwatch \
  /nix/store/sm4kac6173f9aw81mqxpf06mdd1smi90-dovecot-2.4.5 \
  /nix/store/g7d099ankpmy0whiyvbbs743jpv5gbm3-coretoppings-5.0.0 \
  /nix/store/jpl9ya05z7czj3gwp90lvxkyq70whzcq-llpp-42 \
  /nix/store/kk09cn9ppi6nc580vg357rxbjc138446-fragments-3.0.1 \
  /nix/store/avg18v97dlx9fb4dnr0a77kd5bps4niv-kmscon-10.1.2-man \
  /nix/store/0nx9gq49f4q9vw2sx4sv3z160pdzi2kg-transmission-4.1.4 \
  /nix/store/qnc63rv24132wy2h2a6826yd0jvpydrd-dovecot-fts-flatcurve-1.0.5 \
  /nix/store/sa2pii8i6q5pdwp88f1z931fifr1nj65-transmission-4.1.4 \
  /nix/store/d11w9grvh6nvxxrkc3g7w2k8vrwm6dgs-dovecot-pigeonhole-0.5.21.1 \
  /nix/store/cqykblq3hz1acgiczgvyp93glhzny4h4-git-sync-0-unstable-2025-09-10 \
  /nix/store/jyxkc46r3ls8xk2dzqc9glv8jlwyyiq6-kmscon-10.1.2 \
  /nix/store/i1rmqa8xrkrk90bb2x08a8i1g9phd1mn-miriway-26.08.1 \
  /nix/store/626gfi8kfhazqmhvpnzsfvvgmiqvcf1d-transmission-4.1.4 \
  /nix/store/c7s1488ry3i4rr5wwqif62581l6q73f2-transmission-4.1.4 \
  /nix/store/czvb701h6hkd136c2sdmf7mym9asql57-transmission-4.1.4-apparmor \
  /nix/store/3mv38xbiyswkw3xfnm06nfhybf1fksab-transmission-4.1.4-apparmor \
  /nix/store/3w3a3hibqczd12h33rvmnhpkfa40vihn-nixpkgs-lib-tests \
  /nix/store/b3hb0ib5mghq5mgkhsklmqpnsws18cp6-sshlatex-0.8 \
  /nix/store/mgyzg38vss83rxsrcc30qbi0zzbsxd2r-nextcloud-client-35.0.3 \
  /nix/store/yj9z9nmr0m26rqgk0fgm6k7na0wqw8cd-nextcloud-client-35.0.3-dev
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x61s74lf8dqjbh6giwhigirlgqqkgan3-dovecot-pigeonhole-0.5.21.1 \
  /nix/store/wyd4a7lpkshjsmx8lwnyq071cn6rr5ns-miriway-26.08.1 \
  /nix/store/1svq8bzji2nqihnkicjahvfvwqvilv0c-coretoppings-5.0.0 \
  /nix/store/g658sc7hkak2l5ignxyqxdfg0ldhmybp-gitwatch \
  /nix/store/j47sbml9lvy9qdcrk01wj9jn2wfhp1rx-transmission-4.1.4 \
  /nix/store/pac7mxbl5aahm612l7yc6gbqyrcqfwaw-transmission-4.1.4 \
  /nix/store/6w57syhhsxg20dz86pvawic035z6wwj3-llpp-42 \
  /nix/store/wabpw1byhpjj7kw4fws7ykpvsdlmvrh2-fragments-3.0.1 \
  /nix/store/sbq6b8g57shjrnmhnlsq3m49vf1lijkr-nextcloud-client-35.0.3-dev \
  /nix/store/if9yhf8n2y8ps7r18z9bkch9k5y1rfga-kmscon-10.1.2 \
  /nix/store/n4m65z2hf12z2p0lw1bkcawm53rc1hh3-git-sync-0-unstable-2025-09-10 \
  /nix/store/x5mx1939ljl1fqxbghiin14j21w82iyl-dovecot-2.4.5 \
  /nix/store/apdfgh7521a3bp36xyb92i734kizc11b-nixpkgs-lib-tests \
  /nix/store/h18p3c89h981hhdn92rr6mw0rq2dh3ss-transmission-4.1.4-apparmor \
  /nix/store/7jyqz12qzgkfg2r3wa5x1hj1mkbq4nxd-lomiri-session-0.4 \
  /nix/store/7b4sf1b2xxc0b6r3w5iqapg5xfzq659a-inotify-tools-4.26.291 \
  /nix/store/50crxvhxsg2vkcap6nqi4xzccqyw81mi-transmission-4.1.4 \
  /nix/store/vffj30ap96yr83dwa68m7k8yjbqraalm-dovecot-pigeonhole-2.4.5 \
  /nix/store/csw222xpm9cswdsf9fg3bjsc6imwj34v-transmission-4.1.4-apparmor \
  /nix/store/9x7zggjcs0lzk61cc74xaayj3rcg16l1-transmission-4.1.4 \
  /nix/store/dxb0hidrqs3ivffhajvfb5b1smd7sc4w-transmission-4.1.4-apparmor \
  /nix/store/q4nxc3dd12fal0dsjnbj41bi4ygapi7p-transmission-4.1.4-apparmor \
  /nix/store/l5knh8hdl6q3vf7n0m1hbhywlvmxyyjx-dovecot-2.3.21.1 \
  /nix/store/1b3n12zcp0zr6x305xdrdnryhl9mp7va-nextcloud-client-35.0.3 \
  /nix/store/3wphgmqvzmxv2kkdrvwcpqwj3ssp4l45-dovecot-fts-flatcurve-1.0.5 \
  /nix/store/77avwxh9c18c47p44iyjwc21agf2zs1n-sshlatex-0.8 \
  /nix/store/7n7jrp8fyi7l2win6lc1crs4wl09jzb4-kmscon-10.1.2-man \
  /nix/store/3hbxbf1ryx7sg2pxd7fg39yfqj7p0z25-gerbera-3.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 23 packages built:

- dovecot (dovecot_2_4)
- dovecot_2_3
- dovecot_pigeonhole (dovecot_pigeonhole_2_4)
- dovecot_pigeonhole_0_5
- dovecot-fts-flatcurve
- expressvpn
- gerbera
- git-sync
- gitwatch
- inotify-tools
- kmscon
- libtransmission_4
- llpp
- fragments
- miriway
- CuboCore.coretoppings
- sshlatex
- nextcloud-client
- transmission_4
- transmission_4-gtk
- transmission_4-qt
- lomiri.lomiri-session
- tests.lib-tests

---
### `aarch64-linux`

  :white_check_mark: 22 packages built:

- dovecot-fts-flatcurve
- dovecot_2_3
- dovecot (dovecot_2_4)
- dovecot_pigeonhole (dovecot_pigeonhole_2_4)
- dovecot_pigeonhole_0_5
- gerbera
- git-sync
- gitwatch
- inotify-tools
- kmscon
- libtransmission_4
- llpp
- fragments
- miriway
- CuboCore.coretoppings
- sshlatex
- nextcloud-client
- transmission_4
- transmission_4-gtk
- transmission_4-qt
- lomiri.lomiri-session
- tests.lib-tests
