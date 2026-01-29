From: "corps-fini" <corps-fini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texinfo: add texinfoFull with Archive::Zip
Date: Thu, 29 Jan 2026 17:24:27 +0000
Message-ID: <485091.c3819148499@nixpkgs.nixlore.dev>
In-Reply-To: <485091@nixpkgs.nixlore.dev>
References: <485091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485091#issuecomment-3819148499
X-GitHub-Login: corps-fini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dry-run:

```
~ λ. nix-env -f projects/nixpkgs --dry-run -iA texinfoFull
installing 'texinfo-full-7.2'
this derivation will be built:
  /nix/store/9psdx0vm0mnzrjija8b0qihycpppq437-texinfo-full-7.2.drv
these 65 paths will be fetched (112.37 MiB download, 681.10 MiB unpacked):
  /nix/store/6gz4kzl3i8x44pssbnyiahvl5vyc9vcq-acl-2.3.2
  /nix/store/y6n0g6yj0hzdq31q1258jn372kflb4dg-attr-2.5.2
  /nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9
  /nix/store/86s14fyjw29rbc9qjd03ks5sbnzxxpdg-bash-5.3p9-dev
  /nix/store/47mn80zqpygykqailwzw8zlag4cgl75q-binutils-2.44
  /nix/store/c9fc5jv4nm5c6n60k3m38n57c66hb9i0-binutils-2.44-lib
  /nix/store/i6ppbrlpp6yki8qvka7nyv091xa8dchx-binutils-wrapper-2.44
  /nix/store/bhz2i66mwm3vdyslixazss6a46h48ib5-bzip2-1.0.8
  /nix/store/90yw24gqmwph4xjp4mqhpx1y1gcrvqla-bzip2-1.0.8-bin
  /nix/store/i2vmgx46q9hd3z6rigaiman3wl3i2gc4-coreutils-9.9
  /nix/store/yhxa1py6ya5w18c8s4jq0zh8yd34w291-die-hook
  /nix/store/3p87h6dn5i87i3iq9364imzbqgwvkg2p-diffutils-3.12
  /nix/store/g043h47ws2x7icy7qmy7ggqhybbcfk9k-ed-1.22.4
  /nix/store/9v1irc5cj2644cf3j5r3z7x833cablh5-expand-response-params
  /nix/store/nyy0bvgjwd98x7ih8pl6pr79qjljgsf7-file-5.45
  /nix/store/16wfacfgap3chf7mcjnd8dwi85dj4qqi-findutils-4.10.0
  /nix/store/2xq9rayckw8zq26k274xxlikn77jn60j-gawk-5.3.2
  /nix/store/mjf8jlq9grydcdvyw6hb063x5c34g5gf-gcc-15.2.0
  /nix/store/j2kgllgds4w7na8zqv1msi0mpvpjxda8-gcc-15.2.0-lib
  /nix/store/yjmjazfwljzajwq54xlr7vfz77spzr9y-gcc-15.2.0-libgcc
  /nix/store/a245z3cvf9x9sn0xlk6k8j9xhxbhda1z-gcc-wrapper-15.2.0
  /nix/store/wb6rhpznjfczwlwx23zmdrrw74bayxw4-glibc-2.42-47
  /nix/store/0bdqq2z98kg2hfn3k60if6pb5fd5p10h-glibc-2.42-47-bin
  /nix/store/rwalsamz4246k8f1zzxa54qx7w3fbzdg-glibc-2.42-47-dev
  /nix/store/9whrn8kh4r39pf52zlbn7vim0s74qi19-glibc-locales-2.42-47
  /nix/store/1gzg2vdnhdbmbspyvw5gygn9hjjmlff0-gmp-6.3.0
  /nix/store/fg597zq78kc4dpbh0is4khy1qfd81xw4-gmp-with-cxx-6.3.0
  /nix/store/bjgsr6vjn2zvp6xp28zf73ny8fnyy74b-gnu-config-2024-01-01
  /nix/store/sm48yyyq9bv3if5j6r5j6rsg4586lafw-gnu-config-2024-01-01
  /nix/store/02vv0r262agf9j5n2y1gmbjvdf12zkl0-gnugrep-3.12
  /nix/store/vbah5c4rzy1q1hbqhginyxjhj8d4dj8j-gnumake-4.4.1
  /nix/store/ryz8kcrm2bxpccllfqlb7qldsfnqp5c2-gnused-4.9
  /nix/store/qyg62bc2xnpwz0fa9prqxvvk00zj4g9q-gnutar-1.35
  /nix/store/84yyzmxs7mb8nhkvcfv9n1l9irpb6mnq-gzip-1.14
  /nix/store/56q5bvy8f9njwsqj723cjkfhaz70y5i7-isl-0.20
  /nix/store/dlv50v62v4zm9ssjpl76q1s20rdv1wa9-libcap-2.77-lib
  /nix/store/d0d9wqmw5saaynfvmszsda3dmh5q82z8-libidn2-2.3.8
  /nix/store/0jwkg5vcr4b4zi5r5xlg4nizd7h26776-libmpc-1.3.1
  /nix/store/pkphs076yz5ajnqczzj0588n6miph269-libunistring-1.4.1
  /nix/store/bjzcn2mi0vi0wpn5hpn213vfqhyd3yng-libxcrypt-4.5.2
  /nix/store/3h3vbisciry5r5rvwbmn4ij8fvy1zx4b-linux-headers-6.18
  /nix/store/cp7i54jrkql572jljv4nsymn3w9bpiz3-make-shell-wrapper-hook
  /nix/store/v68a321jp4xqmbk0ly5yn1x4a3ky1y8a-mpfr-4.2.2
  /nix/store/z2903hglhpxv4hyczli0ncdf09wmma92-ncurses-6.6
  /nix/store/n7iyqawbhv90ikx7casy5sapwpqj870b-ncurses-6.6-dev
  /nix/store/qmqc18y38gfd8ld9s9hsvrlpi6v8h7mz-ncurses-6.6-man
  /nix/store/wwij6563c6wbg4kzgjhng7vlhf7api19-patch-2.8
  /nix/store/c2p7haf4zzkbrir9zs662r68c5dmylbq-patchelf-0.15.2
  /nix/store/0kgwmi3n8ml2a041a5y9y9ycga3md4dq-pcre2-10.46
  /nix/store/0m9dv7ml6vddmxj79s98l102d03sf9f1-perl-5.42.0
  /nix/store/7vpljgsizkqy38vzs7g7ixqw5v4sf1ar-perl5.42.0-Archive-Zip-1.68
  /nix/store/6hdaxiqhgsp6hrw4sm7d00sfjfmj721d-perl5.42.0-SUPER-1.20190531
  /nix/store/cx5jxd7l6m7bwxm4z29xwmiz1b8pz7vq-perl5.42.0-Sub-Identify-0.14
  /nix/store/fs08mfyql9k3mvzyhqbk3j5bqw7vp4db-perl5.42.0-Test-MockModule-0.177.0
  /nix/store/lsr86qpxgwisc7wapnrybzqwsafhb2wl-procps-4.0.4
  /nix/store/gidygr7l2i5kckd3zv9kfjcymxcycw6y-stdenv-linux
  /nix/store/j03k2ixa399jyadfkgcjvsl1sid6yli6-systemd-minimal-libs-258.3
  /nix/store/v5jj5cqqj25gzfvz3srcs0fdc4bjpqrh-texinfo-7.2.tar.xz
  /nix/store/0faaqpvlnfhfvx7c8db3m8c6ximzx8b8-update-autotools-gnu-config-scripts-hook
  /nix/store/y03z7y8cgdck7vk8qpim30vps4d22gzv-update-autotools-gnu-config-scripts-hook
  /nix/store/c2mdl65f2jq8qngj4smb7f8y15zm3s7d-util-linux-minimal-2.41.3-login
  /nix/store/kbijm6lc9va8xann3cfyam0vczzmwkxj-xgcc-15.2.0-libgcc
  /nix/store/59k463mhfy0i74i6w7d9jabd2rzand2v-xz-5.8.2
  /nix/store/zys6d102zp171wpwcs08g632886w2qxs-xz-5.8.2-bin
  /nix/store/ri9paa3mri4kqakljak8ldvbcp7lpmif-zlib-1.3.1
```
