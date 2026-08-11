From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nanoemoji: 0.15.9 -> 0.16.0
Date: Tue, 11 Aug 2026 18:05:13 +0000
Message-ID: <551514.c5256979533@nixpkgs.nixlore.dev>
In-Reply-To: <551514@nixpkgs.nixlore.dev>
References: <551514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551514#issuecomment-5256979533
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 551514`
Commit: [`b3d137201108dc7ff7a36ea913fbaabc8028cdac`](https://github.com/NixOS/nixpkgs/commit/b3d137201108dc7ff7a36ea913fbaabc8028cdac) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b3d137201108dc7ff7a36ea913fbaabc8028cdac..pull/551514/head))
Merge: [`07da66ea0365aa08c822b52a6a24cb3f808d07e9`](https://github.com/NixOS/nixpkgs/commit/07da66ea0365aa08c822b52a6a24cb3f808d07e9)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/31504306634/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/hnralg3j1wvbmv450jsxx4znsificfib-python3.14-nanoemoji-0.16.0-dist \
  /nix/store/c8f9ycjgljig4ghaqpx7jl4dg10pfrhq-python3.14-nanoemoji-0.16.0 \
  /nix/store/kadf19qrldxb6spb11pdqfarpm102w2k-openmoji-17.0.0 \
  /nix/store/43rb94j49vkk40pbwjdy7gbkq4nbsqx6-python3.14-nanoemoji-0.16.0-dist \
  /nix/store/3h42ll6kwbc56qrzj49sgvmqjiqlilr3-python3.14-notobuilder-0-unstable-2026-06-26-dist \
  /nix/store/mmyh512l70k4ws1piwqqbq9cnyyp8kd4-python3.13-gftools-0.9.998-dist \
  /nix/store/mnl1ynwvlf9pn54d8f8f7j505d4ganfj-openmoji-17.0.0 \
  /nix/store/566p60223jgrapi4w9s319yaw3rip4br-jetbrains-mono-2.304 \
  /nix/store/qkrwsvvd445jh0b8d1xdjy8n3vzli2r8-python3.13-notobuilder-0-unstable-2026-06-26-dist \
  /nix/store/2v77cy9h28z5x726zwillr9hwz6s82vn-python3.13-nanoemoji-0.16.0 \
  /nix/store/s3rgi7vqa8zkqrni5c34cw431hwr022w-serenityos-emoji-font-0-unstable-2025-05-31 \
  /nix/store/a3wr8wcc5nhi87f04k7njrgmkirbkfqk-python3.14-gftools-0.9.998 \
  /nix/store/a5xlrs3mhjgxxfxm4w9mr0w6f9vssahf-python3.14-notobuilder-0-unstable-2026-06-26 \
  /nix/store/gshsvg6bd9mh35adzpakqpfmhz9ficfa-python3.13-notobuilder-0-unstable-2026-06-26 \
  /nix/store/b5p9dmqjyywg0d80mfhhjd0979awc9zx-python3.14-gftools-0.9.998-dist \
  /nix/store/j33fwfgaw3m99axrfsmdxi786fd9rcv2-python3.14-nanoemoji-0.16.0 \
  /nix/store/mw8rlwyjha13p083bvlpiwsnfky3q2pw-python3.13-gftools-0.9.998 \
  /nix/store/04jp9ipfrd54gcvp9p3rnpxc0mc2s9fp-python3.13-nanoemoji-0.16.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/4qfx8nqbhmbfxk1hfxj6anw0dpk40y5z-python3.14-notobuilder-0-unstable-2026-06-26-dist \
  /nix/store/l12zbfigzxxqjmwvhc3qs2g97jlyfqs1-python3.13-nanoemoji-0.16.0 \
  /nix/store/26qs586nwh764pjmkpwrq9hqbm3zvdrr-jetbrains-mono-2.304 \
  /nix/store/lp89rqlnh9hsh3dvsbsfgsjgz3bgv25m-python3.13-notobuilder-0-unstable-2026-06-26 \
  /nix/store/z8nrs4v4pwja7hjp4qviyl73g8jdcv93-serenityos-emoji-font-0-unstable-2025-05-31 \
  /nix/store/kvph5f3y59qlfj24lgbkc2d4j6pd51gy-python3.13-notobuilder-0-unstable-2026-06-26-dist \
  /nix/store/fhqgkxdz0gy24f5z6s8m12kbnichvx1x-openmoji-17.0.0 \
  /nix/store/jywzfzlw8bfl17a6rnb1hwcm5rhrk447-python3.13-gftools-0.9.998-dist \
  /nix/store/2cyfa6q6cq1npklwz6qc9d26dfcwbh95-python3.14-notobuilder-0-unstable-2026-06-26 \
  /nix/store/ygjp3gqj3g8vrzzfdad8jb916pxf6g4p-python3.14-nanoemoji-0.16.0 \
  /nix/store/k62p8yw4r14wgx8wic8wy08wf4dkmxqw-python3.14-nanoemoji-0.16.0-dist \
  /nix/store/9d5xqmvdrszfnf9ddf51whpwpgjf5r37-python3.14-nanoemoji-0.16.0-dist \
  /nix/store/9rjlgamy2dj7za44zf5ydrjif4hdsgfq-python3.14-nanoemoji-0.16.0 \
  /nix/store/kz3yzb3yjq73l21k7m2d61g0lgjgqvla-python3.14-gftools-0.9.998 \
  /nix/store/l2gvdayqkg7md0x73nsnl1gn3k1r64l2-openmoji-17.0.0 \
  /nix/store/zx1qrpf8w4sm036878wsawqj6lhyfd0x-python3.13-nanoemoji-0.16.0-dist \
  /nix/store/5iip2vm6l87sj9mc6mmsj6ai4wlwq2dq-python3.13-gftools-0.9.998 \
  /nix/store/wxlsvrll5qy1xikgfm45ny5q4hfhnqm2-python3.14-gftools-0.9.998-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/nm3b47lrwxjf4s3v95xvj81ssx090418-serenityos-emoji-font-0-unstable-2025-05-31 \
  /nix/store/46bmc7nfhq60lr7fl17qb0y05l1f2j3v-python3.14-gftools-0.9.998-dist \
  /nix/store/zlfq98ll3d99m193khakd9hd3679k557-python3.14-notobuilder-0-unstable-2026-06-26 \
  /nix/store/zg1v2rhl1npmi3d60df0cfwxc1mfy304-python3.13-nanoemoji-0.16.0-dist \
  /nix/store/mp3yg8zs6y2k8pvavgfx8saxads4c6vx-python3.13-notobuilder-0-unstable-2026-06-26 \
  /nix/store/a2fpsm4rl07c6jr0cj42g81dqcfi6bd2-python3.14-nanoemoji-0.16.0-dist \
  /nix/store/8rh99z33b64a3k05830316r8nh5qqbdb-openmoji-17.0.0 \
  /nix/store/vadq5gnf3xmxwln30l1q1ynn1a3qyv7i-openmoji-17.0.0 \
  /nix/store/vsw64dibj0rlkzrpn9az8lhdb0vaqy8l-python3.14-gftools-0.9.998 \
  /nix/store/cy0iw33rbij30g07haxw4bkkwz9vcxka-python3.13-notobuilder-0-unstable-2026-06-26-dist \
  /nix/store/31lfndmkpk4s5i44znq16gyq44ajlm97-python3.14-nanoemoji-0.16.0 \
  /nix/store/9hyyjmb7m2r7adzw68x10n0sb0rcm7hj-python3.14-nanoemoji-0.16.0-dist \
  /nix/store/95pxwdjw9y8b1jabnflpf15y3wa8lvn1-python3.14-notobuilder-0-unstable-2026-06-26-dist \
  /nix/store/i69gm8h86bxb326wigkxfj54alnfnssa-python3.13-gftools-0.9.998 \
  /nix/store/fhxvzv3rllh0pchqq7llyc8mf697nljz-python3.13-nanoemoji-0.16.0 \
  /nix/store/h73v4iy47bz082pz8ykj1qk102c65dlz-jetbrains-mono-2.304 \
  /nix/store/vdbyrizn8fyax0zjb26ydwpgl4kxbp7m-python3.13-gftools-0.9.998-dist \
  /nix/store/qx03hd5bplvq9dklv1354vi6d0nv3a71-python3.14-nanoemoji-0.16.0
```
---
### `x86_64-linux`
:white_check_mark: 11 packages built:

- jetbrains-mono
- nanoemoji
- openmoji-black
- openmoji-color
- python313Packages.gftools
- python313Packages.nanoemoji
- python313Packages.notobuilder
- python314Packages.gftools
- python314Packages.nanoemoji
- python314Packages.notobuilder
- serenityos-emoji-font

---
### `aarch64-linux`
:white_check_mark: 11 packages built:

- jetbrains-mono
- nanoemoji
- openmoji-black
- openmoji-color
- python313Packages.gftools
- python313Packages.nanoemoji
- python313Packages.notobuilder
- python314Packages.gftools
- python314Packages.nanoemoji
- python314Packages.notobuilder
- serenityos-emoji-font

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 11 packages built:

- jetbrains-mono
- nanoemoji
- openmoji-black
- openmoji-color
- python313Packages.gftools
- python313Packages.nanoemoji
- python313Packages.notobuilder
- python314Packages.gftools
- python314Packages.nanoemoji
- python314Packages.notobuilder
- serenityos-emoji-font
