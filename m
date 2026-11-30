From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: bluetooth unusable
Date: Mon, 30 Nov 2026 10:31:23 +0000
Message-ID: <584582.c7275714485@nixpkgs.nixlore.dev>
In-Reply-To: <584582@nixpkgs.nixlore.dev>
References: <584582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/584582#issuecomment-7275714485
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. I will try it.

It does install a lot of packages that i don't need. Would need a more elegant configuration just for the hardware.

```
these 23 derivations will be built:
  /nix/store/hz589bpksrrsyxdy3p0cjigfgfvhm02f-1dbd7cb4-53bc-4857-a5b0-5955c8acaf71_9081931e7d664429a93ffda0db41b7545b7ac257.cab.drv
  /nix/store/i368mrxjixlxlcsy51clp69f0g5ab5gm-2ea9591b-f751-442c-80ce-8f4692cdc67b_6b555a3a288153cf04aec6e03cba360afe2fce34.cab.drv
  /nix/store/v7rbbc4a2nk90xg1c3dbjidmm12j9l4b-aeff215c-3bc4-4d36-a3ea-e14bfa8fa9d2_e58550c4f74a27e51e5cb6868b10ff633fa77164.cab.drv
  /nix/store/8i0h146fjlxxpn7s92fj38nxd07z8866-xone-dongle-firmware-0-unstable-2025-12-18.drv
  /nix/store/0n0ayaybpjamh7jij3a0zaz6hmpq4vlm-xone-dongle-firmware-0-unstable-2025-12-18-zstd.drv
  /nix/store/2n90sjcsv1fz7k4v4b0vnqk8xfpqjhy7-b43-firmware-6.30.163.46.drv
  /nix/store/p7gxs8kakkj9cpf253lkqz952ssccl17-b43-firmware-5.100.138.drv
  /nix/store/6zh00vsisnfj4s58v17d6ladxcpaar4h-b43-firmware-5.100.138-zstd.drv
  /nix/store/gxmjqx0j8z31idj5i9cgaywxajskjvv7-facetimehd-calibration-5.1.5769.drv
  /nix/store/7ws31j2a5rr6vd6vykpx0jsh54izgf1x-facetimehd-calibration-5.1.5769-zstd.drv
  /nix/store/9xcv1jm7q5jq5n61775x6syy0iln1yb0-b43-firmware-6.30.163.46-zstd.drv
  /nix/store/r8j45049kzdrdk2dkc12difr6i4djl68-broadcom-bt-firmware-12.0.1.1012-zstd.drv
  /nix/store/51mnj3bkhrxl4wcyyj1si6lbwsk0wbn1-unpack.drv
  /nix/store/4cv59bp5p0p0jgi4170j83i48wvs1gbr-facetimehd-firmware-1.43_5.drv
  /nix/store/rh4l2kycm5kdnsg8sqzvg67mpd0h1ahi-facetimehd-firmware-1.43_5-zstd.drv
  /nix/store/3zwdlnk95dx5bs77r39nizdz7dl9vf8w-firmware.drv
  /nix/store/sm6wqziqnbwcqigwiw5vvs2nf18b3fxf-linux-6.18.65-modules-shrunk.drv
  /nix/store/d80vbksdwb38vz6avd8mdhvm9qlfa9wh-initrd-linux-6.18.65.drv
  /nix/store/85dvvf47bpm0ci5sscbmqf15k2lsl3kl-boot.json.drv
  /nix/store/zwrd0lv1dxxhn826v2396nzwc6his5jl-etc-modprobe.d-firmware.conf.drv
  /nix/store/akzxigjcwsd1vicyx6rlzpx56v0qp1g3-etc.drv
  /nix/store/fb6fh2f48am6sxalxyqyx217kb2s7b78-activate.drv
  /nix/store/67s4yvqdb202pjmc0dd1vcv5p599pg7p-nixos-system-workstation-26.05.15439.9aa1957a9779.drv
these 28 paths will be fetched (30.9 MiB download, 51.6 MiB unpacked):
  /nix/store/4p9p41lxq342cf8nyxs0wmmg5zbgpayz-1cd6a87c-623f-4407-a52d-c31be49e925c_e19f60808bdcbfbd3c3df6be3e71ffc52e43261e.cab
  /nix/store/4l6pqyl0x5k2rjynijd6qxzfd91mn5fx-OSXUpd10.11.5.dmg
  /nix/store/agw2896mpirsq7cip1r60ynvj88fgmic-b43-fwcutter-019
  /nix/store/i26dklr4c6zq1mpic9bzxm2l4nn81059-broadcom-bt-firmware-12.0.1.1012
  /nix/store/i7r2nrdcvl76gv7x0kdsxzly5i4frkz1-broadcom-wl-5.100.138.tar.bz2
  /nix/store/pngz4vhqy1nnkzk2vnpyxf09bchv4z36-broadcom-wl-6.30.163.46.tar.bz2
  /nix/store/jvx5k1hywd4slv3vzcrjxfwb46azx9ka-c-ares-1.34.9
  /nix/store/yk8hc9wrqj18x3kryhh030wj47yr29pr-cabextract-1.11
  /nix/store/jwqfpmca25xdh1z942zab965skgpq1gi-curl-8.23.0-dev
  /nix/store/5qglhmxfyr434zm4nha95hsqpb9ii26a-gnustep-base-1.29.0-lib
  /nix/store/3ylaws1l3fxnd39l5abanyq04p6p7fwr-gnustep-libobjc-2.3
  /nix/store/l07miq495vdq83zbzxikhf6vwmx5fr9z-gnustep-make-2.9.3
  /nix/store/ilznh6vjp5iw93xk7ycpvdbq0nb9fszk-krb5-1.22.2
  /nix/store/jyjyqzwkjy75v3fydd5bl4ncv5v5vqcr-krb5-1.22.2-dev
  /nix/store/88ny0d1xmrhl3mpp4yp0c6v4d6zc2zs0-libev-4.33
  /nix/store/10lfhnv4p3rbf01w47ds4lby8zmm7fgi-libidn2-2.3.8-bin
  /nix/store/zixrk2lsjs4wvb9yaxrdzg2f1mlpm15v-libidn2-2.3.8-dev
  /nix/store/wzwas35jll1ml4csb35rxp22sv2izajk-libpsl-0.21.5-dev
  /nix/store/jnb3r5lz0fjcbbxwpprkn1jh59hzip05-libssh2-1.11.1-dev
  /nix/store/smdls0pqdrngnlfjhm71prabmkgrsvhv-nghttp2-1.69.0
  /nix/store/w4b712lbj3yp6d6sn618nlaqrcnsvj2w-nghttp2-1.69.0-dev
  /nix/store/ryap451k5h0ayx4g883llppgrafp6jax-nghttp3-1.15.0-dev
  /nix/store/lgv5mlw56xipn2576b459pmb2hvygqi6-ngtcp2-1.22.1-dev
  /nix/store/lffnmwx8b43s3zqsnvcp42xkq2xyd96q-openssl-3.6.5-bin
  /nix/store/rvfykjxskwwhrywx438984zi5rm1lxrh-openssl-3.6.5-dev
  /nix/store/48ji9wsai64wqjd4w7rm9qrwdan9zsrg-unar-1.10.8
  /nix/store/21zrp90b57vkchlfr1a1fb3pjrifrinj-unrar-wrapper-1.0.0
  /nix/store/h134jmpdzal3yxpm2z51jm2d4s34lv4n-xz-5.8.4-dev
```
