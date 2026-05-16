From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-review: enable __structuredAttrs
Date: Sat, 16 May 2026 09:51:42 +0000
Message-ID: <520753.c4466511194@nixpkgs.nixlore.dev>
In-Reply-To: <520753@nixpkgs.nixlore.dev>
References: <520753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520753#issuecomment-4466511194
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520753`
Commit: [`8fb2ea52416e4aa1fbe828e4f3cf100d51f0569d`](https://github.com/NixOS/nixpkgs/commit/8fb2ea52416e4aa1fbe828e4f3cf100d51f0569d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8fb2ea52416e4aa1fbe828e4f3cf100d51f0569d..pull/520753/head))
Merge: [`a21a8b6f85ab82f832983833bee23f0e0bf8a970`](https://github.com/NixOS/nixpkgs/commit/a21a8b6f85ab82f832983833bee23f0e0bf8a970)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/25957442427

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520753-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/acymdiancs97m6iifpv1kpqdyqmx4vz4-nix-update-1.15.0 \
  /nix/store/l614n7r19kia22pmsyzb2ipkd06p2ma9-nix-update-1.15.0-dist \
  /nix/store/v3paqknfg0d66r8yhc5kcwjlgjyrqxfm-nixpkgs-review-3.8.0 \
  /nix/store/ydhjs2x65fmxvy9aw0rj4nzkgjilv3ah-nixpkgs-review-3.8.0-dist \
  /nix/store/18cfbhhqd9jp157ccagj8c84fqjsg5qp-nixpkgs-review-3.8.0 \
  /nix/store/nsvccdrgrp4bpsnjw5is424ivkxxgb8v-nixpkgs-review-3.8.0-dist \
  /nix/store/77g5srrncqkkri277i7x4srza8y7i48j-nix-update-1.15.0 \
  /nix/store/q7fhakv5fi1mmjp05wzj68b72swsbbrw-nix-update-1.15.0-dist \
  /nix/store/qn70ksqc5js6by14qj3jwxb5w15pgclr-nixpkgs-review-3.8.0 \
  /nix/store/rrnlx6y5kcwl7qpf0jvvc84cgjfj5lan-nixpkgs-review-3.8.0-dist \
  /nix/store/b04h8a1xdjwbdr0xqkjrnnrkmcnxyah0-nixpkgs-review-3.8.0 \
  /nix/store/s45jr174i8jjksblmz8ja9zd9bsh9p9w-nixpkgs-review-3.8.0-dist \
  /nix/store/mh5qq3z2v32w3fw5dhx8vifxnnxiarm3-nix-update-1.15.0 \
  /nix/store/il3qmqjkqizsgirs2y1xn2gdv9xrc8n6-nix-update-1.15.0-dist \
  /nix/store/alylw9hc5wjli8q1d0qvd8hbzv8qnngn-nixpkgs-review-3.8.0 \
  /nix/store/1f3w9xmakr3v85vnfzk949iyvd0r5ygf-nixpkgs-review-3.8.0-dist \
  /nix/store/xgqx9d47zr9idl9py5hyirj9wz8m7d4b-nixpkgs-review-3.8.0 \
  /nix/store/383dag4jpjf9pmcvss5ssj9zgr8gff6i-nixpkgs-review-3.8.0-dist \
  /nix/store/04ld28pdbzy9x3ps5aaidlaf1d6bamxb-nix-update-1.15.0 \
  /nix/store/x1f7c77ncm0vigzq3vqdndqs137n7nk8-nix-update-1.15.0-dist \
  /nix/store/q2ck81hlrm7psn4hl2iq6nc7ri6n5rqg-nixpkgs-review-3.8.0 \
  /nix/store/b5nsr4gygq9xa0r363bgjphxdjxdfdw7-nixpkgs-review-3.8.0-dist \
  /nix/store/7jrzr4n6fn8a4wknr9sg3rzvj3zai4j2-nixpkgs-review-3.8.0 \
  /nix/store/66qk8n7qdssyq89q63p79yjwk3gclivg-nixpkgs-review-3.8.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520753-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/ci6ac7r3xw2wnf02d04g109ln9lfd68g-nix-update-1.15.0 \
  /nix/store/mn5rnya0z77b75k77zdf32cyj8nr01w9-nix-update-1.15.0-dist \
  /nix/store/pmrm854z1svpjx7qidcxzicwr78ri1hm-nixpkgs-review-3.8.0 \
  /nix/store/y3w2ywcbdg001s8a73n0h97ibsrwly6f-nixpkgs-review-3.8.0-dist \
  /nix/store/q4mx5m1s8qkpzxg6yivpm2jm02a4cnag-nixpkgs-review-3.8.0 \
  /nix/store/gbn0q2adjk9bzxqm95xahpnahx6s3xjd-nixpkgs-review-3.8.0-dist \
  /nix/store/dhyynrckrvl5v664qcrgvxidd02c0qy2-nix-update-1.15.0 \
  /nix/store/wlk8sd385mm0nd3w5dzfbrg88g9zgk0x-nix-update-1.15.0-dist \
  /nix/store/8g6095nbyrkssyk0wz9vmqhgw325x6h0-nixpkgs-review-3.8.0 \
  /nix/store/5f2wxqp278axaqygdgw3drv5dnf289v8-nixpkgs-review-3.8.0-dist \
  /nix/store/sn3g1qm6skhm3w6s30jhs6jfi7696dy6-nixpkgs-review-3.8.0 \
  /nix/store/2m4qa6745j7plqjz0nfmm6ils7xbd5rk-nixpkgs-review-3.8.0-dist \
  /nix/store/hhh97cv61fyb0bmyciz0b9l5zgqn7zb8-nix-update-1.15.0 \
  /nix/store/9xap34bgdca9p8l36ra2a5pc1f7sxhbb-nix-update-1.15.0-dist \
  /nix/store/393my9ffg7bdswsfv63adw3n2zmbaa5q-nixpkgs-review-3.8.0 \
  /nix/store/7phmfkw490bs0vc07v97nzvbyf7sfmiz-nixpkgs-review-3.8.0-dist \
  /nix/store/603bvkacfa1gxrs199rp1fjgmy8rpyks-nixpkgs-review-3.8.0 \
  /nix/store/2g1m9nkklzsq121d7r3lnx1nckcqmniv-nixpkgs-review-3.8.0-dist \
  /nix/store/5cxdgjaq0ypyba0ars52pbb9da146xpr-nix-update-1.15.0 \
  /nix/store/n5j3cmfxk339328w636qhhpzprj22ii7-nix-update-1.15.0-dist \
  /nix/store/rrhjcbh6w2a40323x03m6kcm9gqd0rbz-nixpkgs-review-3.8.0 \
  /nix/store/2sxj4s64m9q6b6harysanjfynnag9q02-nixpkgs-review-3.8.0-dist \
  /nix/store/3nlfzf981phhay63phaswp0l654c2j60-nixpkgs-review-3.8.0 \
  /nix/store/5i14vv4kx5ycfwskk2wzbbml97i16zba-nixpkgs-review-3.8.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520753-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/657zlfcfwmqp327xpn5l74pv92rcdn3k-nix-update-1.15.0 \
  /nix/store/qcbn7yz8sdqj9zgpkdvcq5p6yic0dqy9-nix-update-1.15.0-dist \
  /nix/store/0agxvqwikz1922b74jr1qmn3czfc7nb3-nixpkgs-review-3.8.0 \
  /nix/store/6vfw5xlq5aa5flh0zh6zk53mx6v7chq2-nixpkgs-review-3.8.0-dist \
  /nix/store/gksqxrvhv6lb33ryclwqkrm8kw92p32c-nixpkgs-review-3.8.0 \
  /nix/store/7mjw91s6l1mn5xzk7a9ghxvyaz9d7x80-nixpkgs-review-3.8.0-dist \
  /nix/store/0gfiagdlb5slifgvc32ssn6s0za6k6b3-nix-update-1.15.0 \
  /nix/store/161df27bxwnfl4nqd144mwmdgc56mk2y-nix-update-1.15.0-dist \
  /nix/store/1wmz383588gq69039qrgp2gxzwfz6lgz-nixpkgs-review-3.8.0 \
  /nix/store/v0s7ywdkk49ypiwqgmilk0zdj5pzi4sm-nixpkgs-review-3.8.0-dist \
  /nix/store/7q8dxgz6nyhxyyic09f6pan5dd1ab0ig-nixpkgs-review-3.8.0 \
  /nix/store/dgalxyww7vrv68317cfaw318zv2lsj87-nixpkgs-review-3.8.0-dist \
  /nix/store/hxxv0r0j1d7db43drmqjcb7rx559h5l1-nix-update-1.15.0 \
  /nix/store/nrvdmgy94pngbwjxhb7x1s1sja0k4i10-nix-update-1.15.0-dist \
  /nix/store/m32vns03mm5ibrl53d37x2aivph9nykj-nixpkgs-review-3.8.0 \
  /nix/store/hjk6mzm9bv9rxd24jl2c3v2c3aylj3k1-nixpkgs-review-3.8.0-dist \
  /nix/store/36l448z5wi0klrq8ixqaf547g8br0m10-nixpkgs-review-3.8.0 \
  /nix/store/qb3m34jmfvrysbhqm3i96njks1z2iplb-nixpkgs-review-3.8.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520753-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/wrvr68bsajn43xdxf34jj00h43v6301p-nix-update-1.15.0 \
  /nix/store/hf1y4lz0g022dc6qpp598fipyv9jd2k8-nix-update-1.15.0-dist \
  /nix/store/gzy95cxnb0nipgihbbfavzb3xy0ggwyf-nixpkgs-review-3.8.0 \
  /nix/store/9plj036nd70d9jbwrbv2gx921pv5vqhh-nixpkgs-review-3.8.0-dist \
  /nix/store/qq9b4q3dzifrwn6ricp3h34cxbhhbd1d-nixpkgs-review-3.8.0 \
  /nix/store/sqv3wl4zkjg3b4d97x0s0jlzswvqly71-nixpkgs-review-3.8.0-dist \
  /nix/store/48qs4iipg1xvr6vn2wakr72wiqcljk6r-nix-update-1.15.0 \
  /nix/store/alvfh3wgvjmmbm26bxkh4m922463phi1-nix-update-1.15.0-dist \
  /nix/store/q27b4b57s40ddqvd8ghyvwdx63l6819l-nixpkgs-review-3.8.0 \
  /nix/store/6c464v1yilfw1xq4w4g06ahmalbnnnsz-nixpkgs-review-3.8.0-dist \
  /nix/store/24ydvac4fqqj8q5kj8hmziiwzfhc2pa8-nixpkgs-review-3.8.0 \
  /nix/store/599rvn8azxg3cym3gbjk46fxmfa23f2m-nixpkgs-review-3.8.0-dist \
  /nix/store/4yvfaz4xwddbap1qfg5bxiwyc3481hax-nix-update-1.15.0 \
  /nix/store/zn38ish85i7cvlqwyh064x26fhsf1cc3-nix-update-1.15.0-dist \
  /nix/store/292vfghgi0rq63lm1rzn4f268d0vqaka-nixpkgs-review-3.8.0 \
  /nix/store/axdjmvp8xqydm4q1cj21i6zdg0rp1zyg-nixpkgs-review-3.8.0-dist \
  /nix/store/dp8yafcfbb8hsis6rpg9rg1nvakvmzqw-nixpkgs-review-3.8.0 \
  /nix/store/dalx8m65vi8k257aywdmmlgsbb812kdg-nixpkgs-review-3.8.0-dist \
  /nix/store/7fvzb0n06z3scrbyfbrawliajjl7ayhp-nix-update-1.15.0 \
  /nix/store/pfyw550d6d7pf15wd95v2vxk6y9syjzk-nix-update-1.15.0-dist \
  /nix/store/s4wmjgp9jlw52v24s0azl2ds27ijg25k-nixpkgs-review-3.8.0 \
  /nix/store/hfp3qadwmhlr0zzxvxqlv33f76m4lqz9-nixpkgs-review-3.8.0-dist \
  /nix/store/zbfhh3ymx0lxszqy619q7mwlaa6r4mbj-nixpkgs-review-3.8.0 \
  /nix/store/3kr26qwrmmf497vcpg29zd0vswbimh7q-nixpkgs-review-3.8.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 24 packages built:

- lixPackageSets.git.nix-update
- lixPackageSets.git.nix-update.dist
- lixPackageSets.git.nixpkgs-review
- lixPackageSets.git.nixpkgs-review.dist
- lixPackageSets.git.nixpkgs-reviewFull
- lixPackageSets.git.nixpkgs-reviewFull.dist
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_95.nix-update)
- lixPackageSets.latest.nix-update.dist (lixPackageSets.lix_2_95.nix-update.dist)
- lixPackageSets.latest.nixpkgs-review (lixPackageSets.lix_2_95.nixpkgs-review)
- lixPackageSets.latest.nixpkgs-review.dist (lixPackageSets.lix_2_95.nixpkgs-review.dist)
- lixPackageSets.latest.nixpkgs-reviewFull (lixPackageSets.lix_2_95.nixpkgs-reviewFull)
- lixPackageSets.latest.nixpkgs-reviewFull.dist (lixPackageSets.lix_2_95.nixpkgs-reviewFull.dist)
- lixPackageSets.stable.nix-update (lixPackageSets.lix_2_94.nix-update)
- lixPackageSets.stable.nix-update.dist (lixPackageSets.lix_2_94.nix-update.dist)
- lixPackageSets.stable.nixpkgs-review (lixPackageSets.lix_2_94.nixpkgs-review)
- lixPackageSets.stable.nixpkgs-review.dist (lixPackageSets.lix_2_94.nixpkgs-review.dist)
- lixPackageSets.stable.nixpkgs-reviewFull (lixPackageSets.lix_2_94.nixpkgs-reviewFull)
- lixPackageSets.stable.nixpkgs-reviewFull.dist (lixPackageSets.lix_2_94.nixpkgs-reviewFull.dist)
- nix-update
- nix-update.dist
- nixpkgs-review
- nixpkgs-review.dist
- nixpkgs-reviewFull
- nixpkgs-reviewFull.dist

---
### `aarch64-linux`

  :white_check_mark: 24 packages built:

- lixPackageSets.git.nix-update
- lixPackageSets.git.nix-update.dist
- lixPackageSets.git.nixpkgs-review
- lixPackageSets.git.nixpkgs-review.dist
- lixPackageSets.git.nixpkgs-reviewFull
- lixPackageSets.git.nixpkgs-reviewFull.dist
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_95.nix-update)
- lixPackageSets.latest.nix-update.dist (lixPackageSets.lix_2_95.nix-update.dist)
- lixPackageSets.latest.nixpkgs-review (lixPackageSets.lix_2_95.nixpkgs-review)
- lixPackageSets.latest.nixpkgs-review.dist (lixPackageSets.lix_2_95.nixpkgs-review.dist)
- lixPackageSets.latest.nixpkgs-reviewFull (lixPackageSets.lix_2_95.nixpkgs-reviewFull)
- lixPackageSets.latest.nixpkgs-reviewFull.dist (lixPackageSets.lix_2_95.nixpkgs-reviewFull.dist)
- lixPackageSets.stable.nix-update (lixPackageSets.lix_2_94.nix-update)
- lixPackageSets.stable.nix-update.dist (lixPackageSets.lix_2_94.nix-update.dist)
- lixPackageSets.stable.nixpkgs-review (lixPackageSets.lix_2_94.nixpkgs-review)
- lixPackageSets.stable.nixpkgs-review.dist (lixPackageSets.lix_2_94.nixpkgs-review.dist)
- lixPackageSets.stable.nixpkgs-reviewFull (lixPackageSets.lix_2_94.nixpkgs-reviewFull)
- lixPackageSets.stable.nixpkgs-reviewFull.dist (lixPackageSets.lix_2_94.nixpkgs-reviewFull.dist)
- nix-update
- nix-update.dist
- nixpkgs-review
- nixpkgs-review.dist
- nixpkgs-reviewFull
- nixpkgs-reviewFull.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 6 packages failed to build:

- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_95.nix-update)
- lixPackageSets.latest.nix-update.dist (lixPackageSets.lix_2_95.nix-update.dist)
- lixPackageSets.latest.nixpkgs-review (lixPackageSets.lix_2_95.nixpkgs-review)
- lixPackageSets.latest.nixpkgs-review.dist (lixPackageSets.lix_2_95.nixpkgs-review.dist)
- lixPackageSets.latest.nixpkgs-reviewFull (lixPackageSets.lix_2_95.nixpkgs-reviewFull)
- lixPackageSets.latest.nixpkgs-reviewFull.dist (lixPackageSets.lix_2_95.nixpkgs-reviewFull.dist)

  :white_check_mark: 18 packages built:

- lixPackageSets.git.nix-update
- lixPackageSets.git.nix-update.dist
- lixPackageSets.git.nixpkgs-review
- lixPackageSets.git.nixpkgs-review.dist
- lixPackageSets.git.nixpkgs-reviewFull
- lixPackageSets.git.nixpkgs-reviewFull.dist
- lixPackageSets.stable.nix-update (lixPackageSets.lix_2_94.nix-update)
- lixPackageSets.stable.nix-update.dist (lixPackageSets.lix_2_94.nix-update.dist)
- lixPackageSets.stable.nixpkgs-review (lixPackageSets.lix_2_94.nixpkgs-review)
- lixPackageSets.stable.nixpkgs-review.dist (lixPackageSets.lix_2_94.nixpkgs-review.dist)
- lixPackageSets.stable.nixpkgs-reviewFull (lixPackageSets.lix_2_94.nixpkgs-reviewFull)
- lixPackageSets.stable.nixpkgs-reviewFull.dist (lixPackageSets.lix_2_94.nixpkgs-reviewFull.dist)
- nix-update
- nix-update.dist
- nixpkgs-review
- nixpkgs-review.dist
- nixpkgs-reviewFull
- nixpkgs-reviewFull.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 24 packages built:

- lixPackageSets.git.nix-update
- lixPackageSets.git.nix-update.dist
- lixPackageSets.git.nixpkgs-review
- lixPackageSets.git.nixpkgs-review.dist
- lixPackageSets.git.nixpkgs-reviewFull
- lixPackageSets.git.nixpkgs-reviewFull.dist
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_95.nix-update)
- lixPackageSets.latest.nix-update.dist (lixPackageSets.lix_2_95.nix-update.dist)
- lixPackageSets.latest.nixpkgs-review (lixPackageSets.lix_2_95.nixpkgs-review)
- lixPackageSets.latest.nixpkgs-review.dist (lixPackageSets.lix_2_95.nixpkgs-review.dist)
- lixPackageSets.latest.nixpkgs-reviewFull (lixPackageSets.lix_2_95.nixpkgs-reviewFull)
- lixPackageSets.latest.nixpkgs-reviewFull.dist (lixPackageSets.lix_2_95.nixpkgs-reviewFull.dist)
- lixPackageSets.stable.nix-update (lixPackageSets.lix_2_94.nix-update)
- lixPackageSets.stable.nix-update.dist (lixPackageSets.lix_2_94.nix-update.dist)
- lixPackageSets.stable.nixpkgs-review (lixPackageSets.lix_2_94.nixpkgs-review)
- lixPackageSets.stable.nixpkgs-review.dist (lixPackageSets.lix_2_94.nixpkgs-review.dist)
- lixPackageSets.stable.nixpkgs-reviewFull (lixPackageSets.lix_2_94.nixpkgs-reviewFull)
- lixPackageSets.stable.nixpkgs-reviewFull.dist (lixPackageSets.lix_2_94.nixpkgs-reviewFull.dist)
- nix-update
- nix-update.dist
- nixpkgs-review
- nixpkgs-review.dist
- nixpkgs-reviewFull
- nixpkgs-reviewFull.dist
