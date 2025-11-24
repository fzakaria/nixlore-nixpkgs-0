From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] funkwhale: init dependencies
Date: Mon, 24 Nov 2025 08:42:18 +0000
Message-ID: <453976.c3569549891@nixpkgs.nixlore.dev>
In-Reply-To: <453976@nixpkgs.nixlore.dev>
References: <453976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453976#issuecomment-3569549891
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453976`
Commit: [`fcd67e5c028f3536ec1dd7c116025aa36f785907`](https://github.com/NixOS/nixpkgs/commit/fcd67e5c028f3536ec1dd7c116025aa36f785907) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fcd67e5c028f3536ec1dd7c116025aa36f785907..pull/453976/head))
Merge: [`a6469a4f9fbd6933c6698cfe45ba28637ab1d7d2`](https://github.com/NixOS/nixpkgs/commit/a6469a4f9fbd6933c6698cfe45ba28637ab1d7d2)

Logs: https://github.com/imincik/nixpkgs-review-gha/actions/runs/19627801533

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-453976-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/wfg5gsg4rxg90b373b4zmp5prn0v3449-python3.12-django-cache-memoize-0.2.1 \
  /nix/store/p6phx39xfkw0hl2vmyj9yyzhbs11wikw-python3.12-django-cache-memoize-0.2.1-dist \
  /nix/store/rf2x60nyl4ppf1b72fh3577s2zwh0cwl-python3.12-lb-matching-tools-2024.01.30.1 \
  /nix/store/69ljd9xs5d73gk08jdggscr9xz453j0r-python3.12-lb-matching-tools-2024.01.30.1-dist \
  /nix/store/sd0vkwvmw5aahix4a416syawi1mkbwav-python3.12-liblistenbrainz-0.6.0 \
  /nix/store/qynl4cza224j18hjdszi980nvb6f9mi6-python3.12-liblistenbrainz-0.6.0-dist \
  /nix/store/600760wwa9v8vd5mlqzdq51q509zl0ws-python3.12-pluralizer-2.0.0 \
  /nix/store/mhf0cfyb039n8kl0x0bn3vl9gfsbc7as-python3.12-pluralizer-2.0.0-dist \
  /nix/store/kza6h5410nwm40a3603z20bwm6yn7fxl-python3.12-python-ffmpeg-2.0.12 \
  /nix/store/zdjyjs3ivy83fm5mznfn34s0n9zks6yy-python3.12-python-ffmpeg-2.0.12-dist \
  /nix/store/cbyc17af2rdzbscgb9fy14lhgldya496-python3.12-requests-http-message-signatures-0.3.0 \
  /nix/store/7ayn0hcg5d8zb9v6wy9pwxzxdjr3lgn8-python3.12-requests-http-message-signatures-0.3.0-dist \
  /nix/store/ljmd3630x5pnmk01yixgpkf5sazpr181-python3.12-troi-2025.08.06.3 \
  /nix/store/r09827pjzqz7h06wlk8v2l8j0ljray7s-python3.12-troi-2025.08.06.3-dist \
  /nix/store/qdfvvqkqlzqnqzjkf7jbfq7z0hx2zyzs-python3.12-typesense-1.1.1 \
  /nix/store/n3431lpnhdwj3l7cipw8gbw93mkzlwkz-python3.12-typesense-1.1.1-dist \
  /nix/store/4791gafsxaxsscg3n0kd9l9qcjbskd2h-python3.13-django-cache-memoize-0.2.1 \
  /nix/store/0ayjclkfvkwvql2l4s08z31x428w8sy9-python3.13-django-cache-memoize-0.2.1-dist \
  /nix/store/28lbpbxrzgirbpz1qsr823pl075h86kc-python3.13-lb-matching-tools-2024.01.30.1 \
  /nix/store/11bbid7wji7965xn5d97d5jrj7g5n6qf-python3.13-lb-matching-tools-2024.01.30.1-dist \
  /nix/store/z9s9ifdg6z021cfzr5x644vd3q9y4f6x-python3.13-liblistenbrainz-0.6.0 \
  /nix/store/qjd0caxdcj6yvwr8a8mhrpl9cqhk7i3r-python3.13-liblistenbrainz-0.6.0-dist \
  /nix/store/wl41iv6jdhaccpi5bdfvwnpghcr996vd-python3.13-pluralizer-2.0.0 \
  /nix/store/7yj1ndqwnya4cxwvj2yf6pc5ds0cdcjb-python3.13-pluralizer-2.0.0-dist \
  /nix/store/myxkpl5qm2zg7sjf4qbkpsg4il3rla2a-python3.13-python-ffmpeg-2.0.12 \
  /nix/store/47ljjykbljxlw5nqj7cr1wp3kl4z53np-python3.13-python-ffmpeg-2.0.12-dist \
  /nix/store/cigajyvrll9gryfg418nr8s5dn6kdywd-python3.13-requests-http-message-signatures-0.3.0 \
  /nix/store/9pm7n9bc90692my347cimz5gs19b3dw2-python3.13-requests-http-message-signatures-0.3.0-dist \
  /nix/store/9c05b6fhsdrxlfy9hdn2smcblj5gnzy5-python3.13-troi-2025.08.06.3 \
  /nix/store/r2shjdzry4lj490dm2nfj00f2wd1xf4c-python3.13-troi-2025.08.06.3-dist \
  /nix/store/57qdm2wr187vrksvzr4nlnvki9sn51bh-python3.13-typesense-1.1.1 \
  /nix/store/isxpmbbw72vvl6db4l042gz011hrf51j-python3.13-typesense-1.1.1-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-453976-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/d1ck2zfxy48zdi1zfsq86s7q8c4b6c8g-python3.12-django-cache-memoize-0.2.1 \
  /nix/store/0vspll0vx3vzhid4msf84c5zds1bl065-python3.12-django-cache-memoize-0.2.1-dist \
  /nix/store/hfpp4dzxq3z2r43ql9cplfdxd5k2mr71-python3.12-lb-matching-tools-2024.01.30.1 \
  /nix/store/iw4gd05lj2nd51ifsf1s9xkgd6pp5clf-python3.12-lb-matching-tools-2024.01.30.1-dist \
  /nix/store/y0b6nvnk9l2yxsnpgcsz5j5n6z85wk59-python3.12-liblistenbrainz-0.6.0 \
  /nix/store/hhwi87pzazhbf6gvwnmg74vsmfs7n75k-python3.12-liblistenbrainz-0.6.0-dist \
  /nix/store/pyasayab1xc7p3vxbgwl54f8mss9xmaj-python3.12-pluralizer-2.0.0 \
  /nix/store/lirr5bkaf72qnm5337x7c7d6mqjyd5j7-python3.12-pluralizer-2.0.0-dist \
  /nix/store/vqmmb3ma2yqap34jifjhliz3v9hb7gcc-python3.12-python-ffmpeg-2.0.12 \
  /nix/store/hgigmrd3zqsa5g6vlww00i98k8l3452v-python3.12-python-ffmpeg-2.0.12-dist \
  /nix/store/rjndaqgkb64ff35ixq05kr3qqddakjbj-python3.12-requests-http-message-signatures-0.3.0 \
  /nix/store/0my3cbiagc4wkaixwgcjz8cdrw3bfbgb-python3.12-requests-http-message-signatures-0.3.0-dist \
  /nix/store/wn5p6fz042bzxbrbi1mjsjwmpz8mrvyf-python3.12-troi-2025.08.06.3 \
  /nix/store/abnka8ffcn173w7vxd5ag3n2xzhways5-python3.12-troi-2025.08.06.3-dist \
  /nix/store/5y2rxzbnn61saqfhichjjc12xqgijj95-python3.12-typesense-1.1.1 \
  /nix/store/5k51p4glia4y8bifzg12qvgnk7ck5hka-python3.12-typesense-1.1.1-dist \
  /nix/store/vd40f9ybvbgisx3c1rqb2x854gphnl9y-python3.13-django-cache-memoize-0.2.1 \
  /nix/store/110f0fgfvg0dpwszyhfq2vw8nah7dr9p-python3.13-django-cache-memoize-0.2.1-dist \
  /nix/store/8hlp55sfcscw3sk30pcpgsm24spq9b3g-python3.13-lb-matching-tools-2024.01.30.1 \
  /nix/store/7v4d8bldy7wdxc9b36j6bi3j4msvsqj1-python3.13-lb-matching-tools-2024.01.30.1-dist \
  /nix/store/22hy92g70v4cadl0n0nrj8b5fpw9pjkd-python3.13-liblistenbrainz-0.6.0 \
  /nix/store/a9frca3sq61svqrn2wdjpflxy0z83a75-python3.13-liblistenbrainz-0.6.0-dist \
  /nix/store/pshgbgj1000mhlrpq7v7h84d01gpg7db-python3.13-pluralizer-2.0.0 \
  /nix/store/9m4a94ryb9qdzbp39lhskm7501hd45wm-python3.13-pluralizer-2.0.0-dist \
  /nix/store/pdhj3pfybdn8j89n7bq2nysqzzvk9fi2-python3.13-python-ffmpeg-2.0.12 \
  /nix/store/q0lmgm7hv0a3ifvlnca825ga9k4xyyzx-python3.13-python-ffmpeg-2.0.12-dist \
  /nix/store/0drjmj2p1667scf8s979ninf1r1298da-python3.13-requests-http-message-signatures-0.3.0 \
  /nix/store/af4l4wb44494mjpbpgjn3vzk91zskg87-python3.13-requests-http-message-signatures-0.3.0-dist \
  /nix/store/qr2y66sip6h5z57ywahm62x1dgmcczyi-python3.13-troi-2025.08.06.3 \
  /nix/store/939khshfss5p69l4mfq82hq1wy1swazj-python3.13-troi-2025.08.06.3-dist \
  /nix/store/jgg8vk930r4kgd66j6k45cy0vhz342zi-python3.13-typesense-1.1.1 \
  /nix/store/afcxwnmpj53jx1rlr0l68l821q9gfvl0-python3.13-typesense-1.1.1-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-453976-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/v66wc2sfgx2xyb28yb6chcp4kqsm3qgx-python3.12-django-cache-memoize-0.2.1 \
  /nix/store/hpyjxbjxfgscnlnzpsl4mmj6i7zv7d2d-python3.12-django-cache-memoize-0.2.1-dist \
  /nix/store/jhschj6d9xzn5582cr5sc0yqhr503xn9-python3.12-lb-matching-tools-2024.01.30.1 \
  /nix/store/3mqlh9q20hrggqq1vfkjk61vqkfqn6yp-python3.12-lb-matching-tools-2024.01.30.1-dist \
  /nix/store/gw6nns55fyy5ql4l8ypqr5874i88hdkn-python3.12-liblistenbrainz-0.6.0 \
  /nix/store/2daihvhwg5bmdd6j9dxkvjdsic7rjd6f-python3.12-liblistenbrainz-0.6.0-dist \
  /nix/store/55nn1fr4xr068di80djx73f7vn06jr92-python3.12-pluralizer-2.0.0 \
  /nix/store/ac1fcq6qj12f7bcidcrw6xmcf844br4k-python3.12-pluralizer-2.0.0-dist \
  /nix/store/43sarmvzwfdvgmmzx113ck1yvr1wk4mb-python3.12-python-ffmpeg-2.0.12 \
  /nix/store/frkb838bahkcg3br6mhvxbsbw4xh8pkx-python3.12-python-ffmpeg-2.0.12-dist \
  /nix/store/pn7mms6aighdfn8hwv9z32cag48ysnk1-python3.12-requests-http-message-signatures-0.3.0 \
  /nix/store/38n9pl9fn6y4n9lx1qr2222cx6bdg215-python3.12-requests-http-message-signatures-0.3.0-dist \
  /nix/store/sss2jmyba14lw31jckl93zsngf05lxca-python3.12-troi-2025.08.06.3 \
  /nix/store/hbsz07hn4wf65xixrssy4rrv96xv2xsf-python3.12-troi-2025.08.06.3-dist \
  /nix/store/hg8yi0ajhaazn6z4ka2shjgz7yijwgw6-python3.12-typesense-1.1.1 \
  /nix/store/35i1f19gkaqnsn5py6laabdzbd45i985-python3.12-typesense-1.1.1-dist \
  /nix/store/qvr2m26havig2ki10cn5cbzhadafcly2-python3.13-django-cache-memoize-0.2.1 \
  /nix/store/x35wd6kwy0w986islba5hyizq5zccp03-python3.13-django-cache-memoize-0.2.1-dist \
  /nix/store/qv6bjqhlnc842gzl20i5c6v3gpd6yzvr-python3.13-lb-matching-tools-2024.01.30.1 \
  /nix/store/hwl9w66mp917l0yl1m3hm9n1lzy9bs71-python3.13-lb-matching-tools-2024.01.30.1-dist \
  /nix/store/hd3crbrpa9h0skna07zns5r57j50mq9i-python3.13-liblistenbrainz-0.6.0 \
  /nix/store/1kvbngk2xspg9ixv3rvk2k3fg3hddcmx-python3.13-liblistenbrainz-0.6.0-dist \
  /nix/store/s62nky80v8dd8ry1m9sy32w75kdqg63b-python3.13-pluralizer-2.0.0 \
  /nix/store/q9jxyjrc321bslp2aahjryfmxy43vnzd-python3.13-pluralizer-2.0.0-dist \
  /nix/store/ca1sfix4jjymnf86rqm7ivaw3kdkzvsl-python3.13-python-ffmpeg-2.0.12 \
  /nix/store/xsz7pn67xpfsjhwgl912r47ili7is6s4-python3.13-python-ffmpeg-2.0.12-dist \
  /nix/store/famcg03fdlvqj24p7qxkc577h79ryryx-python3.13-requests-http-message-signatures-0.3.0 \
  /nix/store/3ag6gbqkg17raajvymzqilnsln932mja-python3.13-requests-http-message-signatures-0.3.0-dist \
  /nix/store/81pw1m7hyy87vsbhy3ajfbdyx2wpvs7g-python3.13-troi-2025.08.06.3 \
  /nix/store/xbnqgk4gjmhmr586vi8kqls1kii3swv4-python3.13-troi-2025.08.06.3-dist \
  /nix/store/r62s7yj7imkijg6b5b0dn4vvg68p18cv-python3.13-typesense-1.1.1 \
  /nix/store/rj5yblh4szidzlnrwhp5zq90vmfvkkx1-python3.13-typesense-1.1.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-453976-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/lcr0fhyx2w6lrfwpbvq6vli572b4iil2-python3.12-django-cache-memoize-0.2.1 \
  /nix/store/cx3zcq333859vra0gk67bj1l84apjik5-python3.12-django-cache-memoize-0.2.1-dist \
  /nix/store/6v6pg8lyhampxxipd23ik02grzjqshp4-python3.12-lb-matching-tools-2024.01.30.1 \
  /nix/store/v68pgdvwdjlgy30ivi7951s246xy1bhg-python3.12-lb-matching-tools-2024.01.30.1-dist \
  /nix/store/4bd40z7462v9flpl0ivvbsykyyqzlq0k-python3.12-liblistenbrainz-0.6.0 \
  /nix/store/15cij25y2jg68sdvdyy241yyllgc3j6i-python3.12-liblistenbrainz-0.6.0-dist \
  /nix/store/ph7sgsjngxvylz49ll9yzxqfiiwccgbr-python3.12-pluralizer-2.0.0 \
  /nix/store/pmff8w8s6k0k30xi85lc7d6xas03nnd1-python3.12-pluralizer-2.0.0-dist \
  /nix/store/amqirfabxv2m42nrfq0hnx6y6xy8a76f-python3.12-python-ffmpeg-2.0.12 \
  /nix/store/krjybqbxzxpabah1fb3i6n1fwbgwm09d-python3.12-python-ffmpeg-2.0.12-dist \
  /nix/store/i21hjsniykmjq9r1nkzpq9f961mwp4ai-python3.12-requests-http-message-signatures-0.3.0 \
  /nix/store/wirw4yz5vbb6s6kx8svmr95x6kyl8n83-python3.12-requests-http-message-signatures-0.3.0-dist \
  /nix/store/v86zc6fskfdskpvzc5qwapv2x5d3pzi4-python3.12-troi-2025.08.06.3 \
  /nix/store/s2m1ccqbpby3js5g3pk2nqwm7wcfl82l-python3.12-troi-2025.08.06.3-dist \
  /nix/store/prz9cllnimr4l289zxdqddxrh6sa01xj-python3.12-typesense-1.1.1 \
  /nix/store/zwsi9bgnfs6hc39h9qhwgr680f3sipl3-python3.12-typesense-1.1.1-dist \
  /nix/store/x5vny3sv66c0h90yn598icyjgam4v3hc-python3.13-django-cache-memoize-0.2.1 \
  /nix/store/qvdysy64jiyr875x385j6v19r8c8w9hl-python3.13-django-cache-memoize-0.2.1-dist \
  /nix/store/r3j06kia11ig1z3nnfbgxw77x450b564-python3.13-lb-matching-tools-2024.01.30.1 \
  /nix/store/idscd41m59mf4hmbrv6icsdlp463f6m6-python3.13-lb-matching-tools-2024.01.30.1-dist \
  /nix/store/xz8zid50riqdli9qj62p435fyz4r4nnh-python3.13-liblistenbrainz-0.6.0 \
  /nix/store/cpyihmhh0g5ly8l2h45nf9iaxjj1447w-python3.13-liblistenbrainz-0.6.0-dist \
  /nix/store/w244ifs8zipxp33a06z29gy4p32r83y4-python3.13-pluralizer-2.0.0 \
  /nix/store/km8a16jrkw4cchzz0zwp7bhl2sfgpvil-python3.13-pluralizer-2.0.0-dist \
  /nix/store/87031wxys1rb0zv38qdmjyfqzrrbc22i-python3.13-python-ffmpeg-2.0.12 \
  /nix/store/mpbk3p2z0jhxvr19bqsjnjwrfyzilh8s-python3.13-python-ffmpeg-2.0.12-dist \
  /nix/store/by9b1ybzz220jidmq1rd8z4np61fcbm7-python3.13-requests-http-message-signatures-0.3.0 \
  /nix/store/njxjqsdvc9hddh655dw9sj2pra5yibyz-python3.13-requests-http-message-signatures-0.3.0-dist \
  /nix/store/v1gis4ir1k73wq882m2z0s0m3kq5va82-python3.13-troi-2025.08.06.3 \
  /nix/store/5dhbg2b54j4q7fa4vig5i8i4ss4qw58b-python3.13-troi-2025.08.06.3-dist \
  /nix/store/bch5q1rcmwvnn530r73abi7vrw5g3xwd-python3.13-typesense-1.1.1 \
  /nix/store/8mflpyn7a8l8x47rjrsyh3dgq001akq2-python3.13-typesense-1.1.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 32 packages built:

- python312Packages.django-cache-memoize
- python312Packages.django-cache-memoize.dist
- python312Packages.lb-matching-tools
- python312Packages.lb-matching-tools.dist
- python312Packages.liblistenbrainz
- python312Packages.liblistenbrainz.dist
- python312Packages.pluralizer
- python312Packages.pluralizer.dist
- python312Packages.python-ffmpeg
- python312Packages.python-ffmpeg.dist
- python312Packages.requests-http-message-signatures
- python312Packages.requests-http-message-signatures.dist
- python312Packages.troi
- python312Packages.troi.dist
- python312Packages.typesense
- python312Packages.typesense.dist
- python313Packages.django-cache-memoize
- python313Packages.django-cache-memoize.dist
- python313Packages.lb-matching-tools
- python313Packages.lb-matching-tools.dist
- python313Packages.liblistenbrainz
- python313Packages.liblistenbrainz.dist
- python313Packages.pluralizer
- python313Packages.pluralizer.dist
- python313Packages.python-ffmpeg
- python313Packages.python-ffmpeg.dist
- python313Packages.requests-http-message-signatures
- python313Packages.requests-http-message-signatures.dist
- python313Packages.troi
- python313Packages.troi.dist
- python313Packages.typesense
- python313Packages.typesense.dist

---
### `aarch64-linux`

  :white_check_mark: 32 packages built:

- python312Packages.django-cache-memoize
- python312Packages.django-cache-memoize.dist
- python312Packages.lb-matching-tools
- python312Packages.lb-matching-tools.dist
- python312Packages.liblistenbrainz
- python312Packages.liblistenbrainz.dist
- python312Packages.pluralizer
- python312Packages.pluralizer.dist
- python312Packages.python-ffmpeg
- python312Packages.python-ffmpeg.dist
- python312Packages.requests-http-message-signatures
- python312Packages.requests-http-message-signatures.dist
- python312Packages.troi
- python312Packages.troi.dist
- python312Packages.typesense
- python312Packages.typesense.dist
- python313Packages.django-cache-memoize
- python313Packages.django-cache-memoize.dist
- python313Packages.lb-matching-tools
- python313Packages.lb-matching-tools.dist
- python313Packages.liblistenbrainz
- python313Packages.liblistenbrainz.dist
- python313Packages.pluralizer
- python313Packages.pluralizer.dist
- python313Packages.python-ffmpeg
- python313Packages.python-ffmpeg.dist
- python313Packages.requests-http-message-signatures
- python313Packages.requests-http-message-signatures.dist
- python313Packages.troi
- python313Packages.troi.dist
- python313Packages.typesense
- python313Packages.typesense.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 32 packages built:

- python312Packages.django-cache-memoize
- python312Packages.django-cache-memoize.dist
- python312Packages.lb-matching-tools
- python312Packages.lb-matching-tools.dist
- python312Packages.liblistenbrainz
- python312Packages.liblistenbrainz.dist
- python312Packages.pluralizer
- python312Packages.pluralizer.dist
- python312Packages.python-ffmpeg
- python312Packages.python-ffmpeg.dist
- python312Packages.requests-http-message-signatures
- python312Packages.requests-http-message-signatures.dist
- python312Packages.troi
- python312Packages.troi.dist
- python312Packages.typesense
- python312Packages.typesense.dist
- python313Packages.django-cache-memoize
- python313Packages.django-cache-memoize.dist
- python313Packages.lb-matching-tools
- python313Packages.lb-matching-tools.dist
- python313Packages.liblistenbrainz
- python313Packages.liblistenbrainz.dist
- python313Packages.pluralizer
- python313Packages.pluralizer.dist
- python313Packages.python-ffmpeg
- python313Packages.python-ffmpeg.dist
- python313Packages.requests-http-message-signatures
- python313Packages.requests-http-message-signatures.dist
- python313Packages.troi
- python313Packages.troi.dist
- python313Packages.typesense
- python313Packages.typesense.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 32 packages built:

- python312Packages.django-cache-memoize
- python312Packages.django-cache-memoize.dist
- python312Packages.lb-matching-tools
- python312Packages.lb-matching-tools.dist
- python312Packages.liblistenbrainz
- python312Packages.liblistenbrainz.dist
- python312Packages.pluralizer
- python312Packages.pluralizer.dist
- python312Packages.python-ffmpeg
- python312Packages.python-ffmpeg.dist
- python312Packages.requests-http-message-signatures
- python312Packages.requests-http-message-signatures.dist
- python312Packages.troi
- python312Packages.troi.dist
- python312Packages.typesense
- python312Packages.typesense.dist
- python313Packages.django-cache-memoize
- python313Packages.django-cache-memoize.dist
- python313Packages.lb-matching-tools
- python313Packages.lb-matching-tools.dist
- python313Packages.liblistenbrainz
- python313Packages.liblistenbrainz.dist
- python313Packages.pluralizer
- python313Packages.pluralizer.dist
- python313Packages.python-ffmpeg
- python313Packages.python-ffmpeg.dist
- python313Packages.requests-http-message-signatures
- python313Packages.requests-http-message-signatures.dist
- python313Packages.troi
- python313Packages.troi.dist
- python313Packages.typesense
- python313Packages.typesense.dist
