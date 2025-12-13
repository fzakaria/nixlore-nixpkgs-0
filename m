From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] nix-update: 1.13.1 -> 1.14.0
Date: Sat, 13 Dec 2025 21:10:33 +0000
Message-ID: <470529.c3649815949@nixpkgs.nixlore.dev>
In-Reply-To: <470529@nixpkgs.nixlore.dev>
References: <470529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470529#issuecomment-3649815949
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 470529`
Commit: [`b13f0695cd4df89fe6316ef17170dc5c334ecc90`](https://github.com/NixOS/nixpkgs/commit/b13f0695cd4df89fe6316ef17170dc5c334ecc90) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b13f0695cd4df89fe6316ef17170dc5c334ecc90..pull/470529/head))
Merge: [`dee6930d0f5d00b4d8800754f8d79320e98bc3ee`](https://github.com/NixOS/nixpkgs/commit/dee6930d0f5d00b4d8800754f8d79320e98bc3ee)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20197540710

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-470529-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/a3cbm38cz8h2cw912dxv5yz7p1k5bl4d-chirpstack-concentratord-4.5.3 \
  /nix/store/2dfgcsja7jpla0a634bc5ggkv60m0vd9-corto-2025.07 \
  /nix/store/smda340ckvkywyz43vwrgdxq1faxaraz-crush-0.18.3 \
  /nix/store/838b08g363mac0f08sr5i8175f3nfbkd-gcalcli-4.5.1 \
  /nix/store/wg2dm7k13mknzjvdr67v73b0w9yddnmh-gcalcli-4.5.1-dist \
  /nix/store/0ir6qwcrarjrsblvcd1q9b4c9grsyhkd-kcl-0.11.4 \
  /nix/store/drh7gihqf8nf90s78s50wcwkim9mb18z-nix-update-1.14.0 \
  /nix/store/nyfz4dl0p80n5mblav892cz3zadwkxmv-nix-update-1.14.0-dist \
  /nix/store/4yf168gqysdl7ih2xdib2fv9r9gsgnmz-nix-update-1.14.0 \
  /nix/store/1njaspiqqk0x6min803ilaxv9gq907b0-nix-update-1.14.0-dist \
  /nix/store/lj45brm0jbbs4l4k5vl9kgq8rw76f9il-nix-update-1.14.0 \
  /nix/store/jmbw0x50iapb8w1a2qg3bvmfkx6512cp-nix-update-1.14.0-dist \
  /nix/store/d7wzhgfg9wyh5pn6cxkhy6myv8akkl0y-localtunnel-2.0.2 \
  /nix/store/p458slmky5a2rbnx48icmpp43jk8vc0i-mdwatch-0.1.15 \
  /nix/store/vzyz47sn7sszl6iab6qql78s11vgm9sr-meshlab-2025.07 \
  /nix/store/hr3lnpa3r0mxfh3nxaz2fsaqfs7sv9bi-mlv-app-1.15 \
  /nix/store/gbmhw681r8a15lg5k69ns07gw7l3z09d-nix-update-1.14.0 \
  /nix/store/741jlfmv6h5wcllm0mpl9vkk7nvycpq4-nix-update-1.14.0-dist \
  /nix/store/8d1ac1csi3rnjhi6yzpgym1riv747sq8-pymeshlab-2025.7 \
  /nix/store/p65wbw7vc53iymylf8lqvr1mpc1gs01f-sus-compiler-0.3.0-unstable-2025-08-28 \
  /nix/store/b5fxmqizid4g21lqqp2i09bwnw53v65n-nexus-2025.05 \
  /nix/store/ysy9y3aywrmw4mhbv18kajln66mc5cyz-nexus-2025.05-bin \
  /nix/store/40xknshxq72cyrnzy8vy3pjd1f5xq9ha-xosd-xft-1.1.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-470529-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/fdpwak8pmj1757k9rp4prwlii6dh9znc-chirpstack-concentratord-4.5.3 \
  /nix/store/8vpj6kaj41y1dx20b6q0i465prvv1nss-corto-2025.07 \
  /nix/store/2xkfwv81ks1rl3rzbzdkkm815bvd178l-crush-0.18.3 \
  /nix/store/78hp7d73k7q2r6lpdww5ir7axd204czr-gcalcli-4.5.1 \
  /nix/store/0k1ws6q7yf2hn2qgrq2c5b4wb1ng8fha-gcalcli-4.5.1-dist \
  /nix/store/w5ndk0vipgfgj9mv18dmvh59r6mllah9-kcl-0.11.4 \
  /nix/store/9x4v6fhskd7y9vdmc82zfs8c3xsw9269-nix-update-1.14.0 \
  /nix/store/ci5bz9d2cbblvh9phqj8pz94jkp26vdf-nix-update-1.14.0-dist \
  /nix/store/9ccfyyvj054qr962sd4gh9j6sp87q347-nix-update-1.14.0 \
  /nix/store/4wzipyzxrl3v61xgr71djr7xwcakfxyz-nix-update-1.14.0-dist \
  /nix/store/r5sjl44f739q30zjmgmdvbhajx5va5in-nix-update-1.14.0 \
  /nix/store/zjh1xq6lx1sa12hhbpf7ys2fzd139x8f-nix-update-1.14.0-dist \
  /nix/store/mq2zfvwf7rsna0w4x3gzl2578nk63qxx-localtunnel-2.0.2 \
  /nix/store/w03509hb0hg4nsxksx7phwspj2wbnk5f-mdwatch-0.1.15 \
  /nix/store/awhs36jg993dvjmhx1c1mq58lc4idax2-meshlab-2025.07 \
  /nix/store/i8jfmvyansjvfpcjbs1dfr7k73i0p1c9-nix-update-1.14.0 \
  /nix/store/9548x3nmmzs88fndmsy41x0j6ghf1v0z-nix-update-1.14.0-dist \
  /nix/store/srwgx7ak92cy3i041w0jzbvk6qrl7yid-pymeshlab-2025.7 \
  /nix/store/zc1pgygy9f5m5bdpv9vhprk4jys5zyb0-sus-compiler-0.3.0-unstable-2025-08-28 \
  /nix/store/3zmv32rfch0pwjwmyxhm0lskk6zmkf7v-nexus-2025.05 \
  /nix/store/bsrhxr9d1g4n9lfi1lya6gk9lmg72mgn-nexus-2025.05-bin \
  /nix/store/ih1ab2hs5wpap8vql1qlhfiqbh6m79qn-xosd-xft-1.1.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-470529-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/vy0dz5h7hlad6pg5q9zqxdspqpb3fm4d-corto-2025.07 \
  /nix/store/4jisi47a201jiqj5q3q1ciqa6cx3sks0-gcalcli-4.5.1 \
  /nix/store/n4kijz22wmzq60qz58vwrw4cy42v3z1a-gcalcli-4.5.1-dist \
  /nix/store/ddgxbmpjdakv0fjc3d94v0hay9vhyqr5-kcl-0.11.4 \
  /nix/store/y08a943ln692ash3fgnysy494xy0abmz-nix-update-1.14.0 \
  /nix/store/6mixr1kxc4fqqaw94vigqm69gkg0kwmz-nix-update-1.14.0-dist \
  /nix/store/fn39wxcwdi28k3m6lhphfwg14i7zwxqm-nix-update-1.14.0 \
  /nix/store/gagfsy1ldm70qkkh6559jm6zlm8kv40n-nix-update-1.14.0-dist \
  /nix/store/bqy15kfqd3ga6f0pxgjkyzyjnmff3694-nix-update-1.14.0 \
  /nix/store/kckk33nb8hcd9g11qranpvkqwc3r2g7s-nix-update-1.14.0-dist \
  /nix/store/sg4lackg7jdrkj1lqn859hxpfy93lcqm-localtunnel-2.0.2 \
  /nix/store/nhgxl1dphj6aisxsji16l8glmj92cn7l-mdwatch-0.1.15 \
  /nix/store/a4vds6hx9kp3cmdawsrk55qldv1s27sd-nix-update-1.14.0 \
  /nix/store/hd1abzahvp0w4zz21rsr54rncz2s5x0s-nix-update-1.14.0-dist \
  /nix/store/lhs0hyix1xkmfbylbmqbr6ai1s3g3i6p-sus-compiler-0.3.0-unstable-2025-08-28 \
  /nix/store/xs6ixz334n0386y2p9pazqaqyw87gyn5-nexus-2025.05 \
  /nix/store/04b52ld56h8rixv10mqksbrw8ji0c1b9-nexus-2025.05-bin
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-470529-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/yjxj49w22m9qakg6fq8nz7s7xdcy2i4i-corto-2025.07 \
  /nix/store/rfp3slcq5fspliybbara2c1ddc6xflxr-crush-0.18.3 \
  /nix/store/s4qqixjgfq62bgz17qcnanpkh7r6rhbc-gcalcli-4.5.1 \
  /nix/store/kmxh0gq7crplaw55ajaq2plmzmj8p7wg-gcalcli-4.5.1-dist \
  /nix/store/iaz256iwvmsq74ls19yn4arzcm0sffiv-kcl-0.11.4 \
  /nix/store/27bf0y3ypfnx24r4kbrg5nw3ld0h6xqn-nix-update-1.14.0 \
  /nix/store/3wrnp17cf6jc9lzr8cc0qxqgimg0xasc-nix-update-1.14.0-dist \
  /nix/store/mll1naimk9hcckzmfjll077kspdnm6pp-nix-update-1.14.0 \
  /nix/store/kak74rnvq7jj1wl0dfjv8yi9dfl5zvag-nix-update-1.14.0-dist \
  /nix/store/xigl5gw9sc3fkwyyn9z9zgckp5l3xpnf-nix-update-1.14.0 \
  /nix/store/b4015kbndaj1pbfpzpabxmh9ryp9a71j-nix-update-1.14.0-dist \
  /nix/store/80lya0wmydbb4m76q0az7k798l5zad3n-localtunnel-2.0.2 \
  /nix/store/2apyjmy2x2jwsl55vzlhz2myvk33h6bh-mdwatch-0.1.15 \
  /nix/store/radmllbvxw069rngnm9wc33jnpf2jyjc-nix-update-1.14.0 \
  /nix/store/p16z3gay2yg64p8a8dpd30rwnjbx2l7x-nix-update-1.14.0-dist \
  /nix/store/qq2k7m0hsjs78h8j18h9s7sj03pvssw1-sus-compiler-0.3.0-unstable-2025-08-28 \
  /nix/store/p0dy581rwasvqdlyp6dmzn9dsax4njxj-nexus-2025.05 \
  /nix/store/yi402spvbxgfkbgda3giamb7vlxfl871-nexus-2025.05-bin
```
---
### `x86_64-linux`

  :white_check_mark: 23 packages built:

- chirpstack-concentratord
- corto
- crush
- gcalcli
- gcalcli.dist
- kcl
- lixPackageSets.git.nix-update
- lixPackageSets.git.nix-update.dist
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_94.nix-update)
- lixPackageSets.latest.nix-update.dist (lixPackageSets.lix_2_94.nix-update.dist)
- lixPackageSets.stable.nix-update (lixPackageSets.lix_2_93.nix-update)
- lixPackageSets.stable.nix-update.dist (lixPackageSets.lix_2_93.nix-update.dist)
- localtunnel
- mdwatch
- meshlab
- mlv-app
- nix-update
- nix-update.dist
- python312Packages.pymeshlab (python313Packages.pymeshlab)
- sus-compiler
- vclab-nexus
- vclab-nexus.bin
- xosd-xft

---
### `aarch64-linux`

  :white_check_mark: 22 packages built:

- chirpstack-concentratord
- corto
- crush
- gcalcli
- gcalcli.dist
- kcl
- lixPackageSets.git.nix-update
- lixPackageSets.git.nix-update.dist
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_94.nix-update)
- lixPackageSets.latest.nix-update.dist (lixPackageSets.lix_2_94.nix-update.dist)
- lixPackageSets.stable.nix-update (lixPackageSets.lix_2_93.nix-update)
- lixPackageSets.stable.nix-update.dist (lixPackageSets.lix_2_93.nix-update.dist)
- localtunnel
- mdwatch
- meshlab
- nix-update
- nix-update.dist
- python312Packages.pymeshlab (python313Packages.pymeshlab)
- sus-compiler
- vclab-nexus
- vclab-nexus.bin
- xosd-xft

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- crush
- meshlab
- python312Packages.pymeshlab (python313Packages.pymeshlab)

  :white_check_mark: 17 packages built:

- corto
- gcalcli
- gcalcli.dist
- kcl
- lixPackageSets.git.nix-update
- lixPackageSets.git.nix-update.dist
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_94.nix-update)
- lixPackageSets.latest.nix-update.dist (lixPackageSets.lix_2_94.nix-update.dist)
- lixPackageSets.stable.nix-update (lixPackageSets.lix_2_93.nix-update)
- lixPackageSets.stable.nix-update.dist (lixPackageSets.lix_2_93.nix-update.dist)
- localtunnel
- mdwatch
- nix-update
- nix-update.dist
- sus-compiler
- vclab-nexus
- vclab-nexus.bin

---

Error logs: `x86_64-darwin`

crush
<pre>--- FAIL: TestBackgroundShellManager_Get (0.08s)
    background_test.go:63: expected to find the background shell
panic: runtime error: invalid memory address or nil pointer dereference [recovered, repanicked]
[signal SIGSEGV: segmentation violation code=0x1 addr=0x8 pc=0x59aa1ad]

goroutine 22 [running]:
testing.tRunner.func1.2({0x5a92060, 0x5cf8f70})
	/nix/store/1rqpvp45rl4sr1l0czrlbmv8jqj9sa7r-go-1.25.4/share/go/src/testing/testing.go:1872 +0x237
testing.tRunner.func1()
	/nix/store/1rqpvp45rl4sr1l0czrlbmv8jqj9sa7r-go-1.25.4/share/go/src/testing/testing.go:1875 +0x35b
panic({0x5a92060?, 0x5cf8f70?})
	/nix/store/1rqpvp45rl4sr1l0czrlbmv8jqj9sa7r-go-1.25.4/share/go/src/runtime/panic.go:783 +0x132
github.com/charmbracelet/crush/internal/shell.TestBackgroundShellManager_Get(0xc000083500)
	/nix/build/nix-6563-2918899350/source/internal/shell/background_test.go:66 +0x14d
testing.tRunner(0xc000083500, 0x5aea9a8)
	/nix/store/1rqpvp45rl4sr1l0czrlbmv8jqj9sa7r-go-1.25.4/share/go/src/testing/testing.go:1934 +0xea
created by testing.(*T).Run in goroutine 1
	/nix/store/1rqpvp45rl4sr1l0czrlbmv8jqj9sa7r-go-1.25.4/share/go/src/testing/testing.go:1997 +0x465
FAIL	github.com/charmbracelet/crush/internal/shell	0.976s
FAIL</pre>

meshlab
<pre>patching file src/external/levmar.cmake
patching file src/external/lib3mf.cmake
patching file src/external/libigl.cmake
patching file src/external/nexus.cmake
patching file src/CMakeLists.txt
patching file src/Config.cmake.in
patching file src/common/CMakeLists.txt
patching file src/meshlabplugins/io_base/CMakeLists.txt
applying patch /nix/store/cr374x9wf7qpfvwkjddf8kpjrmjcc2dh-no-plist.patch
can&#x27;t find file to patch at input line 3
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|--- src/meshlab/CMakeLists.txt.orig	2025-10-05 23:04:12.786192073 +0200
|+++ src/meshlab/CMakeLists.txt	2025-10-05 23:04:16.379256637 +0200
--------------------------
File to patch:
Skip this patch? [y]
Skipping patch.
1 out of 1 hunk ignored</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- meshlab
- python312Packages.pymeshlab (python313Packages.pymeshlab)

  :white_check_mark: 18 packages built:

- corto
- crush
- gcalcli
- gcalcli.dist
- kcl
- lixPackageSets.git.nix-update
- lixPackageSets.git.nix-update.dist
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_94.nix-update)
- lixPackageSets.latest.nix-update.dist (lixPackageSets.lix_2_94.nix-update.dist)
- lixPackageSets.stable.nix-update (lixPackageSets.lix_2_93.nix-update)
- lixPackageSets.stable.nix-update.dist (lixPackageSets.lix_2_93.nix-update.dist)
- localtunnel
- mdwatch
- nix-update
- nix-update.dist
- sus-compiler
- vclab-nexus
- vclab-nexus.bin

---

Error logs: `aarch64-darwin`

meshlab
<pre>patching file src/external/levmar.cmake
patching file src/external/lib3mf.cmake
patching file src/external/libigl.cmake
patching file src/external/nexus.cmake
patching file src/CMakeLists.txt
patching file src/Config.cmake.in
patching file src/common/CMakeLists.txt
patching file src/meshlabplugins/io_base/CMakeLists.txt
applying patch /nix/store/cr374x9wf7qpfvwkjddf8kpjrmjcc2dh-no-plist.patch
can&#x27;t find file to patch at input line 3
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|--- src/meshlab/CMakeLists.txt.orig	2025-10-05 23:04:12.786192073 +0200
|+++ src/meshlab/CMakeLists.txt	2025-10-05 23:04:16.379256637 +0200
--------------------------
File to patch:
Skip this patch? [y]
Skipping patch.
1 out of 1 hunk ignored</pre>
