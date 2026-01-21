From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcachefs-tools: 1.35.1 -> 1.35.2
Date: Wed, 21 Jan 2026 05:33:39 +0000
Message-ID: <482171.c3776274904@nixpkgs.nixlore.dev>
In-Reply-To: <482171@nixpkgs.nixlore.dev>
References: <482171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482171#issuecomment-3776274904
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 482171`
Commit: [`eeac7f90c9d31fb2b104fc848e44c7aa35aaef61`](https://github.com/NixOS/nixpkgs/commit/eeac7f90c9d31fb2b104fc848e44c7aa35aaef61) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/eeac7f90c9d31fb2b104fc848e44c7aa35aaef61..pull/482171/head))
Merge: [`a562cf9882b2e1a395faa0834087ec2c8e51c5f1`](https://github.com/NixOS/nixpkgs/commit/a562cf9882b2e1a395faa0834087ec2c8e51c5f1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/21198028423

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-482171-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/19ak07rgwv5h1694dly9f5szyn37impn-bcachefs-tools-1.35.2 \
  /nix/store/gm10brmcm5h0ydg63wblgjjh1dilfmvc-bcachefs-tools-1.35.2-dkms \
  /nix/store/m7vqaajcc7fcp3cdfhyf7z7jlnv5xskx-calamares-wrapped \
  /nix/store/2s81k0dw3f7gd28l9jrx5rkcgd8byprm-calamares-3.4.0 \
  /nix/store/xw9g54xbs178c0i5806iic5xkpnxf0l6-calamares-3.4.0-debug \
  /nix/store/fb9dnkqyiwkv32g3kpj7mnjzv8mcs369-gparted-1.7.0 \
  /nix/store/hq7c5rbrpdwrycr0k8vm29n9zb5mx1nq-kpmcore-25.12.1 \
  /nix/store/3i3mjpw1p7xplzs48g04dhjxxwgabiqf-kpmcore-25.12.1-debug \
  /nix/store/bqzsjh7m9va7nalqq1drvzj3gsxaz4ds-kpmcore-25.12.1-dev \
  /nix/store/ns74rgs981r8vqhnaj9pacl0mxvxvgyc-kpmcore-25.12.1-devtools \
  /nix/store/3cg460gbww7h1byb426j15534hsikl35-partitionmanager-25.12.1 \
  /nix/store/g8izrcazrvqx0z46i8h2g16yanc9896c-partitionmanager-25.12.1-debug \
  /nix/store/gjy9sp071bsdx235qh85rcrhpr6749vj-partitionmanager-25.12.1-dev \
  /nix/store/6d0b5jmcgivv5362b41pk6kgzgppxcsk-partitionmanager-25.12.1-devtools \
  /nix/store/9przwvcf1fhg5hfk2i28rnjf6fzwlqa2-bcachefs-6.18.6-1.35.2 \
  /nix/store/07jczixsjp97n79zh54d1gjbi0wc1l3n-bcachefs-6.18.5-1.35.2 \
  /nix/store/5wcs0pbf6w2l84zg6jhlpblkx5v7l1i4-bcachefs-6.18.5-1.35.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-482171-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8jvdyzzcap6k4dsq3lc5vh5bqzy61nkc-bcachefs-tools-1.35.2 \
  /nix/store/f01h58dmj9zif9h7hpyp6hr5w77gq3n1-bcachefs-tools-1.35.2-dkms \
  /nix/store/pmjf9v2mixabszjxx6cw8cv8gr1znwqs-calamares-3.4.0 \
  /nix/store/qxj862v9nrz6vrk38kwxfnr0caxw94ab-calamares-wrapped \
  /nix/store/0xik99xgvdky4nm1p4ksrzi0hqg0x8pz-calamares-3.4.0-debug \
  /nix/store/9dwkjmiz4r3s9p893w2vppr4shmsg88l-gparted-1.7.0 \
  /nix/store/lf0swm8whn7ps498xnxndxa5j23lz4fr-kpmcore-25.12.1 \
  /nix/store/l25cv4cyffs7ywva1p82cfnfp55lm61p-kpmcore-25.12.1-debug \
  /nix/store/lazx7mm86x2vbz9l8w9haig331ipijh1-kpmcore-25.12.1-dev \
  /nix/store/hgs7vik9j4n0j8yp4mk1wdy84f61waaw-kpmcore-25.12.1-devtools \
  /nix/store/p3w8ys3cr2fwnajsq5hxj0sq1ngxgg8q-partitionmanager-25.12.1 \
  /nix/store/7zgb0gfzmnq86rw1mllxl0ynr5mwr08m-partitionmanager-25.12.1-debug \
  /nix/store/wiwnhp227sirgqa7jw803bnhfsgjl6q4-partitionmanager-25.12.1-dev \
  /nix/store/kznj31s6dfnw0ysp6wbg3pbry7yxw4fh-partitionmanager-25.12.1-devtools \
  /nix/store/sw6wj9dpcmym4j7ixsmgrg3l7p901bvy-bcachefs-6.18.6-1.35.2
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- linuxPackages_lqx.bcachefs (linuxKernel.packages.linux_lqx.bcachefs)

  :white_check_mark: 17 packages built:

- bcachefs-tools
- bcachefs-tools.dkms
- calamares
- calamares-nixos
- calamares.debug
- gparted-full
- kdePackages.kpmcore
- kdePackages.kpmcore.debug
- kdePackages.kpmcore.dev
- kdePackages.kpmcore.devtools
- kdePackages.partitionmanager
- kdePackages.partitionmanager.debug
- kdePackages.partitionmanager.dev
- kdePackages.partitionmanager.devtools
- linuxPackages_latest.bcachefs (linuxKernel.packages.linux_6_18.bcachefs)
- linuxPackages_xanmod_latest.bcachefs (linuxKernel.packages.linux_xanmod_latest.bcachefs, linuxPackages_xanmod_stable.bcachefs)
- linuxPackages_zen.bcachefs (linuxKernel.packages.linux_zen.bcachefs)

---

Error logs: `x86_64-linux`

linuxPackages_lqx.bcachefs
<pre>  CC [M]  src/fs/bcachefs/data/reflink.o
  CC [M]  src/fs/bcachefs/data/update.o
  CC [M]  src/fs/bcachefs/data/write.o
  CC [M]  src/fs/bcachefs/debug/debug.o
src/fs/bcachefs/data/write.c: In function &#x27;__wp_update_state&#x27;:
src/fs/bcachefs/data/write.c:657:32: error: &#x27;struct task_struct&#x27; has no member named &#x27;se&#x27;
  657 |                 u64 runtime = p-&gt;se.sum_exec_runtime +
      |                                ^~
src/fs/bcachefs/data/write.c:658:33: error: &#x27;struct task_struct&#x27; has no member named &#x27;se&#x27;
  658 |                         (now - p-&gt;se.exec_start);
      |                                 ^~
make[5]: *** [/nix/store/an30gvrd4n36q08x7f1f8dspqxy3bida-linux-lqx-6.18.4-dev/lib/modules/6.18.4-lqx1/source/scripts/Makefile.build:287: src/fs/bcachefs/data/write.o] Error 1
make[5]: *** Waiting for unfinished jobs....
make[4]: *** [/nix/store/an30gvrd4n36q08x7f1f8dspqxy3bida-linux-lqx-6.18.4-dev/lib/modules/6.18.4-lqx1/source/scripts/Makefile.build:544: src/fs/bcachefs] Error 2
make[3]: *** [/nix/store/an30gvrd4n36q08x7f1f8dspqxy3bida-linux-lqx-6.18.4-dev/lib/modules/6.18.4-lqx1/source/Makefile:2008: .] Error 2
make[2]: *** [/nix/store/an30gvrd4n36q08x7f1f8dspqxy3bida-linux-lqx-6.18.4-dev/lib/modules/6.18.4-lqx1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/bcachefs-tools-1.35.2-dkms&#x27;
make[1]: *** [/nix/store/an30gvrd4n36q08x7f1f8dspqxy3bida-linux-lqx-6.18.4-dev/lib/modules/6.18.4-lqx1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/an30gvrd4n36q08x7f1f8dspqxy3bida-linux-lqx-6.18.4-dev/lib/modules/6.18.4-lqx1/build&#x27;
make: *** [Makefile:9: default] Error 2</pre>

---
### `aarch64-linux`

  :white_check_mark: 15 packages built:

- bcachefs-tools
- bcachefs-tools.dkms
- calamares
- calamares-nixos
- calamares.debug
- gparted-full
- kdePackages.kpmcore
- kdePackages.kpmcore.debug
- kdePackages.kpmcore.dev
- kdePackages.kpmcore.devtools
- kdePackages.partitionmanager
- kdePackages.partitionmanager.debug
- kdePackages.partitionmanager.dev
- kdePackages.partitionmanager.devtools
- linuxPackages_latest.bcachefs (linuxKernel.packages.linux_6_18.bcachefs)
