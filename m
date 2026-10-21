From: "programmerlexi" <programmerlexi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: graalvmPackages.graalvm-oracle_17
Date: Wed, 21 Oct 2026 15:08:37 +0000
Message-ID: <576888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576888
X-GitHub-Login: programmerlexi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Try to build it

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
no Makefile or custom installPhase, doing nothing
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
moving /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/man to /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/librmi.so
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libjsound.so
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libjavajpeg.so
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libjimage.so
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libmlib_image.so
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libjli.so
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libtrufflenfi.so
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/jspawnhelper
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libjaas.so
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/server/libjsig.so
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/server/libjvm.so
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libattach.so
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libnative-image-agent.so
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libj2gss.so
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libfontmanager.so
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libprefs.so
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/svm/bin/native-image
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/svm/builder/lib/libreporterchelper.so
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/jexec
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libzip.so
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libsyslookup.so
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libawt_headless.so
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libawt.so
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libextnet.so
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libjdwp.so
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libjawt.so
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/liblcms.so
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libmanagement.so
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libverify.so
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libawt_xawt.so
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libj2pcsc.so
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libinstrument.so
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libsaproc.so
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libmanagement_ext.so
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libsplashscreen.so
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libnio.so
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libjsig.so
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libmanagement_agent.so
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libjvmcicompiler.so
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libjsvml.so
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libsctp.so
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libdt_socket.so
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libnative-image-diagnostics-agent.so
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libjava.so
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libnet.so
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libj2pkcs11.so
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.jstack-wrapped
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.jpackage-wrapped
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.javadoc-wrapped
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.jinfo-wrapped
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.jcmd-wrapped
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.jlink-wrapped
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.jdb-wrapped
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.jshell-wrapped
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.jrunscript-wrapped
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.serialver-wrapped
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.jdeprscan-wrapped
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.javac-wrapped
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.jstat-wrapped
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.jarsigner-wrapped
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.jdeps-wrapped
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.jps-wrapped
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.jmap-wrapped
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.jconsole-wrapped
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.keytool-wrapped
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.jar-wrapped
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.javap-wrapped
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.rmiregistry-wrapped
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.java-wrapped
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.native-image-inspect-wrapped
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.jstatd-wrapped
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.jfr-wrapped
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.jmod-wrapped
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.jimage-wrapped
shrinking /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.jhsdb-wrapped
checking for references to /build/ in /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17...
gzipping man pages under /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/share/man/
patching script interpreter paths in /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17
/nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/polyglot/bin/polyglot: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/nnm9gdr70ihc6zc9298mzz8jpcgaciql-bash-5.3p20/bin/bash"
/nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/svm/bin/rebuild-images: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/nnm9gdr70ihc6zc9298mzz8jpcgaciql-bash-5.3p20/bin/bash"
/nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/svm/bin/native-image-configure: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/nnm9gdr70ihc6zc9298mzz8jpcgaciql-bash-5.3p20/bin/bash"
/nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/installer/bin/gu: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/nnm9gdr70ihc6zc9298mzz8jpcgaciql-bash-5.3p20/bin/bash"
automatically fixing dependencies for ELF files
{'add_existing': True,
 'append_rpaths': [],
 'extra_args': [],
 'ignore_missing': [],
 'keep_libc': False,
 'libs': [PosixPath('/nix/store/9ika5s969fh9ayh4js9kd3j1n4lq8knq-unzip-6.0/lib'),
          PosixPath('/nix/store/wnxl2v5a9rm80kixrg45k99d0s78zqsv-make-shell-wrapper-hook/lib'),
          PosixPath('/nix/store/06il2mnivfxvf14xzkyb1vwcgvzidybq-die-hook/lib'),
          PosixPath('/nix/store/24zxb4wfmwvnbjjk2jdkzmj7irk41w3w-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/svn7l592bhwfwycqg7bi4fq3lr2rg999-auto-patchelf-0-unstable-2024-08-14/lib'),
          PosixPath('/nix/store/0a584d1b9csvk900bdg4pf7vzkx1v7jl-binutils-wrapper-2.46/lib'),
          PosixPath('/nix/store/dl38pix4jvabi5smb9wywhp6pimmpva6-patchelf-0.19.2/lib'),
          PosixPath('/nix/store/yj2m2q5r6ncrb0hnm5w2xagvd7fvrhsj-update-autotools-gnu-config-scripts-hook/lib'),
          PosixPath('/nix/store/0y5xmdb7qfvimjwbq7ibg1xdgkgjwqng-no-broken-symlinks.sh/lib'),
          PosixPath('/nix/store/cv1d7p48379km6a85h4zp6kr86brh32q-audit-tmpdir.sh/lib'),
          PosixPath('/nix/store/85clx3b0xkdf58jn161iy80y5223ilbi-compress-man-pages.sh/lib'),
          PosixPath('/nix/store/p3l1a5y7nllfyrjn2krlwgcc3z0cd3fq-make-symlinks-relative.sh/lib'),
          PosixPath('/nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh/lib'),
          PosixPath('/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh/lib'),
          PosixPath('/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh/lib'),
          PosixPath('/nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh/lib'),
          PosixPath('/nix/store/yzh0fbrlmkv6m2y6km6zn6mwnwdv51xf-multiple-outputs.sh/lib'),
          PosixPath('/nix/store/x8c40nfigps493a07sdr2pm5s9j1cdc0-patch-shebangs.sh/lib'),
          PosixPath('/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh/lib'),
          PosixPath('/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh/lib'),
          PosixPath('/nix/store/z7k98578dfzi6l3hsvbivzm7hfqlk0zc-set-source-date-epoch-to-latest.sh/lib'),
          PosixPath('/nix/store/89igyzp72y4ky0qyj4x5r52z84w203ki-strip.sh/lib'),
          PosixPath('/nix/store/r5ri78axx1qggkjq3vawywlzglg70b5w-gcc-wrapper-16.2.0/lib'),
          PosixPath('/nix/store/fi98g122a3kzbschgvbvsqvpyxrmqvvl-binutils-wrapper-2.46/lib'),
          PosixPath('/nix/store/2i6275l3cc1y4iy7gi6p6v4h51wlr1xs-alsa-lib-1.2.16.1-dev/lib'),
          PosixPath('/nix/store/4kj51k0kzrbwx5m4h3fpjkkl5wc2gdbd-alsa-lib-1.2.16.1/lib'),
          PosixPath('/nix/store/n91hch2rxkkv07ykp39i70lksbnb5cyh-fontconfig-2.18.3-dev/lib'),
          PosixPath('/nix/store/jpnd5wfvvva2hp63wl348ldxgl4lk25a-freetype-2.14.3-dev/lib'),
          PosixPath('/nix/store/a76rmqrp6l3w6h9pppfwzb3s6dzi0y4g-zlib-1.3.2-dev/lib'),
          PosixPath('/nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib'),
          PosixPath('/nix/store/spahkc8n306pyh52fzfp5chzrcsaibhx-bzip2-1.0.8-dev/lib'),
          PosixPath('/nix/store/ai2km55ba8bxrn64xx7p9lgvrrzdzv43-bzip2-1.0.8-bin/lib'),
          PosixPath('/nix/store/zx4ag3v11v9rl0iqvg6vzbpflzlg0dk2-bzip2-1.0.8/lib'),
          PosixPath('/nix/store/vqqz42af3hm89plcfg6sxmic32v2praa-brotli-1.2.0-dev/lib'),
          PosixPath('/nix/store/b8g0didzv422qhw67dh67wldkc9wkpdf-brotli-1.2.0-lib/lib'),
          PosixPath('/nix/store/aqg090a82fsn92fvq2pafs1kig928m6g-brotli-1.2.0/lib'),
          PosixPath('/nix/store/27jrn36s7jkk6xv6vgi9kq8shkybafp1-libpng-apng-1.6.59-dev/lib'),
          PosixPath('/nix/store/f0x9fvndvxhjcr6ggbl0di49ba5alfzm-libpng-apng-1.6.59/lib'),
          PosixPath('/nix/store/zj7yb55h1zpmxmw6dp817n6y0370wji0-freetype-2.14.3/lib'),
          PosixPath('/nix/store/5m6pqb4gihxwzj174k7s0xparwbvv8xa-expat-2.9.0-dev/lib'),
          PosixPath('/nix/store/7rx5im6jbgyfhrl0lc0kyxd9yf14rdxc-expat-2.9.0/lib'),
          PosixPath('/nix/store/p7zanfhhr29x98dy5bjd1zlk2k1ab173-fontconfig-2.18.3-bin/lib'),
          PosixPath('/nix/store/hxbi1p1xhgkyjxg7zmyi9qwac5yc4i8j-fontconfig-2.18.3-lib/lib'),
          PosixPath('/nix/store/7a2cjhcgzyym5zaz6m4fksw47qvm150w-gcc-16.2.0-lib/lib'),
          PosixPath('/nix/store/a8jdfjk13g79r4s5nwxplfyzlfca36m5-libx11-1.8.13-dev/lib'),
          PosixPath('/nix/store/ysvdkrs0mb3wn66fd2jkf2110r6nycvv-xorgproto-2025.1/lib'),
          PosixPath('/nix/store/rck9w8gj3r2w2z1xpw15g1fvpzi8iz9h-libx11-1.8.13/lib'),
          PosixPath('/nix/store/k13kzjmbcynxd2d2kz82zvnwnsvac29y-libxext-1.3.7-dev/lib'),
          PosixPath('/nix/store/h63nh9nh68id4waxjip21fk32fddqcns-libxau-1.0.12-dev/lib'),
          PosixPath('/nix/store/anh1ib7l6ksrwr45kiwgz906vfi0vr5x-libxau-1.0.12/lib'),
          PosixPath('/nix/store/jv299gdhi825viip0rxdq10z6iikiigj-libxext-1.3.7/lib'),
          PosixPath('/nix/store/n5fasp0zm39wjzglmlaz33nzmii2rhs6-libxi-1.8.3-dev/lib'),
          PosixPath('/nix/store/7q0sn1dzc8qz17gsglppanyvn2inj8gl-libxfixes-6.0.2-dev/lib'),
          PosixPath('/nix/store/dz1628lmvs9ag2bpygh6zkp9wkyr3jz2-libxfixes-6.0.2/lib'),
          PosixPath('/nix/store/y9cls6f6wyf1xpw0hw1ds7vw5k4lybni-libxi-1.8.3/lib'),
          PosixPath('/nix/store/8yg5h2xinsmnqpapr6f19y562l6q1slv-libxrender-0.9.12-dev/lib'),
          PosixPath('/nix/store/zd0sngvnqdvid0v24xc4vrchnai7vj1i-libxrender-0.9.12/lib'),
          PosixPath('/nix/store/hsrpd3vwsx7vw55l76s1x3f94j0gfacs-libxtst-1.2.5/lib'),
          PosixPath('/nix/store/hfgqb1ssvvw15b2jnf0lgxbarmpyicda-set-java-classpath-hook/lib'),
          PosixPath('/nix/store/9ika5s969fh9ayh4js9kd3j1n4lq8knq-unzip-6.0/lib'),
          PosixPath('/nix/store/wnxl2v5a9rm80kixrg45k99d0s78zqsv-make-shell-wrapper-hook/lib'),
          PosixPath('/nix/store/06il2mnivfxvf14xzkyb1vwcgvzidybq-die-hook/lib'),
          PosixPath('/nix/store/24zxb4wfmwvnbjjk2jdkzmj7irk41w3w-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/svn7l592bhwfwycqg7bi4fq3lr2rg999-auto-patchelf-0-unstable-2024-08-14/lib'),
          PosixPath('/nix/store/0a584d1b9csvk900bdg4pf7vzkx1v7jl-binutils-wrapper-2.46/lib'),
          PosixPath('/nix/store/dl38pix4jvabi5smb9wywhp6pimmpva6-patchelf-0.19.2/lib'),
          PosixPath('/nix/store/yj2m2q5r6ncrb0hnm5w2xagvd7fvrhsj-update-autotools-gnu-config-scripts-hook/lib'),
          PosixPath('/nix/store/0y5xmdb7qfvimjwbq7ibg1xdgkgjwqng-no-broken-symlinks.sh/lib'),
          PosixPath('/nix/store/cv1d7p48379km6a85h4zp6kr86brh32q-audit-tmpdir.sh/lib'),
          PosixPath('/nix/store/85clx3b0xkdf58jn161iy80y5223ilbi-compress-man-pages.sh/lib'),
          PosixPath('/nix/store/p3l1a5y7nllfyrjn2krlwgcc3z0cd3fq-make-symlinks-relative.sh/lib'),
          PosixPath('/nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh/lib'),
          PosixPath('/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh/lib'),
          PosixPath('/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh/lib'),
          PosixPath('/nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh/lib'),
          PosixPath('/nix/store/yzh0fbrlmkv6m2y6km6zn6mwnwdv51xf-multiple-outputs.sh/lib'),
          PosixPath('/nix/store/x8c40nfigps493a07sdr2pm5s9j1cdc0-patch-shebangs.sh/lib'),
          PosixPath('/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh/lib'),
          PosixPath('/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh/lib'),
          PosixPath('/nix/store/z7k98578dfzi6l3hsvbivzm7hfqlk0zc-set-source-date-epoch-to-latest.sh/lib'),
          PosixPath('/nix/store/89igyzp72y4ky0qyj4x5r52z84w203ki-strip.sh/lib'),
          PosixPath('/nix/store/r5ri78axx1qggkjq3vawywlzglg70b5w-gcc-wrapper-16.2.0/lib'),
          PosixPath('/nix/store/fi98g122a3kzbschgvbvsqvpyxrmqvvl-binutils-wrapper-2.46/lib'),
          PosixPath('/nix/store/2i6275l3cc1y4iy7gi6p6v4h51wlr1xs-alsa-lib-1.2.16.1-dev/lib'),
          PosixPath('/nix/store/4kj51k0kzrbwx5m4h3fpjkkl5wc2gdbd-alsa-lib-1.2.16.1/lib'),
          PosixPath('/nix/store/n91hch2rxkkv07ykp39i70lksbnb5cyh-fontconfig-2.18.3-dev/lib'),
          PosixPath('/nix/store/jpnd5wfvvva2hp63wl348ldxgl4lk25a-freetype-2.14.3-dev/lib'),
          PosixPath('/nix/store/a76rmqrp6l3w6h9pppfwzb3s6dzi0y4g-zlib-1.3.2-dev/lib'),
          PosixPath('/nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib'),
          PosixPath('/nix/store/spahkc8n306pyh52fzfp5chzrcsaibhx-bzip2-1.0.8-dev/lib'),
          PosixPath('/nix/store/ai2km55ba8bxrn64xx7p9lgvrrzdzv43-bzip2-1.0.8-bin/lib'),
          PosixPath('/nix/store/zx4ag3v11v9rl0iqvg6vzbpflzlg0dk2-bzip2-1.0.8/lib'),
          PosixPath('/nix/store/vqqz42af3hm89plcfg6sxmic32v2praa-brotli-1.2.0-dev/lib'),
          PosixPath('/nix/store/b8g0didzv422qhw67dh67wldkc9wkpdf-brotli-1.2.0-lib/lib'),
          PosixPath('/nix/store/aqg090a82fsn92fvq2pafs1kig928m6g-brotli-1.2.0/lib'),
          PosixPath('/nix/store/27jrn36s7jkk6xv6vgi9kq8shkybafp1-libpng-apng-1.6.59-dev/lib'),
          PosixPath('/nix/store/f0x9fvndvxhjcr6ggbl0di49ba5alfzm-libpng-apng-1.6.59/lib'),
          PosixPath('/nix/store/zj7yb55h1zpmxmw6dp817n6y0370wji0-freetype-2.14.3/lib'),
          PosixPath('/nix/store/5m6pqb4gihxwzj174k7s0xparwbvv8xa-expat-2.9.0-dev/lib'),
          PosixPath('/nix/store/7rx5im6jbgyfhrl0lc0kyxd9yf14rdxc-expat-2.9.0/lib'),
          PosixPath('/nix/store/p7zanfhhr29x98dy5bjd1zlk2k1ab173-fontconfig-2.18.3-bin/lib'),
          PosixPath('/nix/store/hxbi1p1xhgkyjxg7zmyi9qwac5yc4i8j-fontconfig-2.18.3-lib/lib'),
          PosixPath('/nix/store/7a2cjhcgzyym5zaz6m4fksw47qvm150w-gcc-16.2.0-lib/lib'),
          PosixPath('/nix/store/a8jdfjk13g79r4s5nwxplfyzlfca36m5-libx11-1.8.13-dev/lib'),
          PosixPath('/nix/store/ysvdkrs0mb3wn66fd2jkf2110r6nycvv-xorgproto-2025.1/lib'),
          PosixPath('/nix/store/rck9w8gj3r2w2z1xpw15g1fvpzi8iz9h-libx11-1.8.13/lib'),
          PosixPath('/nix/store/k13kzjmbcynxd2d2kz82zvnwnsvac29y-libxext-1.3.7-dev/lib'),
          PosixPath('/nix/store/h63nh9nh68id4waxjip21fk32fddqcns-libxau-1.0.12-dev/lib'),
          PosixPath('/nix/store/anh1ib7l6ksrwr45kiwgz906vfi0vr5x-libxau-1.0.12/lib'),
          PosixPath('/nix/store/jv299gdhi825viip0rxdq10z6iikiigj-libxext-1.3.7/lib'),
          PosixPath('/nix/store/n5fasp0zm39wjzglmlaz33nzmii2rhs6-libxi-1.8.3-dev/lib'),
          PosixPath('/nix/store/7q0sn1dzc8qz17gsglppanyvn2inj8gl-libxfixes-6.0.2-dev/lib'),
          PosixPath('/nix/store/dz1628lmvs9ag2bpygh6zkp9wkyr3jz2-libxfixes-6.0.2/lib'),
          PosixPath('/nix/store/y9cls6f6wyf1xpw0hw1ds7vw5k4lybni-libxi-1.8.3/lib'),
          PosixPath('/nix/store/8yg5h2xinsmnqpapr6f19y562l6q1slv-libxrender-0.9.12-dev/lib'),
          PosixPath('/nix/store/zd0sngvnqdvid0v24xc4vrchnai7vj1i-libxrender-0.9.12/lib'),
          PosixPath('/nix/store/hsrpd3vwsx7vw55l76s1x3f94j0gfacs-libxtst-1.2.5/lib'),
          PosixPath('/nix/store/hfgqb1ssvvw15b2jnf0lgxbarmpyicda-set-java-classpath-hook/lib')],
 'paths': [PosixPath('/nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17')],
 'preserve_origin': False,
 'recursive': True,
 'relativize_rpath': False,
 'runtime_dependencies': [],
 'structured_logs': False}
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/librmi.so
    libjvm.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/server
setting RPATH to: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/server
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libjsound.so
    libjava.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
    libjvm.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/server
    libasound.so.2 -> found: /nix/store/4kj51k0kzrbwx5m4h3fpjkkl5wc2gdbd-alsa-lib-1.2.16.1/lib
setting RPATH to: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib:/nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/server:/nix/store/4kj51k0kzrbwx5m4h3fpjkkl5wc2gdbd-alsa-lib-1.2.16.1/lib
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libjavajpeg.so
    libjava.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
    libjvm.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/server
setting RPATH to: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib:/nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/server
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libjimage.so
    libjvm.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/server
setting RPATH to: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/server
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libmlib_image.so
    libjava.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
    libjvm.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/server
setting RPATH to: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib:/nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/server
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libjli.so
    libz.so.1 -> found: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib
setting RPATH to: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libtrufflenfi.so
setting interpreter of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/jspawnhelper
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/jspawnhelper
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libjaas.so
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libattach.so
    libjava.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
    libjvm.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/server
setting RPATH to: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib:/nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/server
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libnative-image-agent.so
    libz.so.1 -> found: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib
setting RPATH to: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libj2gss.so
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libfontmanager.so
    libfreetype.so.6 -> found: /nix/store/zj7yb55h1zpmxmw6dp817n6y0370wji0-freetype-2.14.3/lib
    libawt.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
    libjava.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
    libjvm.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/server
setting RPATH to: /nix/store/zj7yb55h1zpmxmw6dp817n6y0370wji0-freetype-2.14.3/lib:/nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib:/nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/server
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libprefs.so
    libjvm.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/server
    libjava.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
setting RPATH to: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/server:/nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
setting interpreter of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/jexec
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/jexec
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libzip.so
    libjvm.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/server
    libjava.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
    libz.so.1 -> found: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib
setting RPATH to: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/server:/nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib:/nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libsyslookup.so
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libawt_headless.so
    libawt.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
    libjvm.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/server
    libjava.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
setting RPATH to: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib:/nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/server
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libawt.so
    libjvm.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/server
    libjava.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
setting RPATH to: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/server:/nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libextnet.so
    libjava.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
    libjvm.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/server
setting RPATH to: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib:/nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/server
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libjdwp.so
    libjava.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
    libjvm.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/server
setting RPATH to: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib:/nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/server
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libjawt.so
    libawt.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
    libawt_xawt.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
    libjava.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
    libjvm.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/server
setting RPATH to: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib:/nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/server
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/liblcms.so
    libawt.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
    libjvm.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/server
    libjava.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
setting RPATH to: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib:/nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/server
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libmanagement.so
    libjava.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
    libjvm.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/server
setting RPATH to: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib:/nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/server
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libverify.so
    libjvm.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/server
setting RPATH to: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/server
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libawt_xawt.so
    libawt.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
    libXext.so.6 -> found: /nix/store/jv299gdhi825viip0rxdq10z6iikiigj-libxext-1.3.7/lib
    libX11.so.6 -> found: /nix/store/rck9w8gj3r2w2z1xpw15g1fvpzi8iz9h-libx11-1.8.13/lib
    libXrender.so.1 -> found: /nix/store/zd0sngvnqdvid0v24xc4vrchnai7vj1i-libxrender-0.9.12/lib
    libXtst.so.6 -> found: /nix/store/hsrpd3vwsx7vw55l76s1x3f94j0gfacs-libxtst-1.2.5/lib
    libXi.so.6 -> found: /nix/store/y9cls6f6wyf1xpw0hw1ds7vw5k4lybni-libxi-1.8.3/lib
    libjava.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
    libjvm.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/server
setting RPATH to: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib:/nix/store/jv299gdhi825viip0rxdq10z6iikiigj-libxext-1.3.7/lib:/nix/store/rck9w8gj3r2w2z1xpw15g1fvpzi8iz9h-libx11-1.8.13/lib:/nix/store/zd0sngvnqdvid0v24xc4vrchnai7vj1i-libxrender-0.9.12/lib:/nix/store/hsrpd3vwsx7vw55l76s1x3f94j0gfacs-libxtst-1.2.5/lib:/nix/store/y9cls6f6wyf1xpw0hw1ds7vw5k4lybni-libxi-1.8.3/lib:/nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/server
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libj2pcsc.so
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libinstrument.so
    libjava.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
    libjvm.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/server
    libz.so.1 -> found: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib
    libjli.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
setting RPATH to: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib:/nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/server:/nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libsaproc.so
    libjava.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
setting RPATH to: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libmanagement_ext.so
    libjava.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
    libjvm.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/server
setting RPATH to: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib:/nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/server
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libsplashscreen.so
    libjava.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
    libjvm.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/server
    libX11.so.6 -> found: /nix/store/rck9w8gj3r2w2z1xpw15g1fvpzi8iz9h-libx11-1.8.13/lib
    libXext.so.6 -> found: /nix/store/jv299gdhi825viip0rxdq10z6iikiigj-libxext-1.3.7/lib
    libz.so.1 -> found: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib
setting RPATH to: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib:/nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/server:/nix/store/rck9w8gj3r2w2z1xpw15g1fvpzi8iz9h-libx11-1.8.13/lib:/nix/store/jv299gdhi825viip0rxdq10z6iikiigj-libxext-1.3.7/lib:/nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libnio.so
    libjava.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
    libnet.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
setting RPATH to: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libjsig.so
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libmanagement_agent.so
    libjava.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
    libjvm.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/server
setting RPATH to: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib:/nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/server
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libjvmcicompiler.so
    libz.so.1 -> found: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib
setting RPATH to: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libjsvml.so
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libsctp.so
    libnio.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
    libnet.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
    libjava.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
    libjvm.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/server
setting RPATH to: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib:/nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/server
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libdt_socket.so
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libnative-image-diagnostics-agent.so
    libz.so.1 -> found: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib
setting RPATH to: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libjava.so
    libjvm.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/server
setting RPATH to: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/server
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libnet.so
    libjvm.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/server
    libjava.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
setting RPATH to: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/server:/nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/libj2pkcs11.so
setting interpreter of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.jstack-wrapped
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.jstack-wrapped
    libz.so.1 -> found: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib
    libjli.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
setting RPATH to: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib:/nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
setting interpreter of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.jpackage-wrapped
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.jpackage-wrapped
    libz.so.1 -> found: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib
    libjli.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
setting RPATH to: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib:/nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
setting interpreter of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.javadoc-wrapped
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.javadoc-wrapped
    libz.so.1 -> found: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib
    libjli.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
setting RPATH to: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib:/nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
setting interpreter of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.jinfo-wrapped
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.jinfo-wrapped
    libz.so.1 -> found: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib
    libjli.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
setting RPATH to: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib:/nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
setting interpreter of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.jcmd-wrapped
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.jcmd-wrapped
    libz.so.1 -> found: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib
    libjli.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
setting RPATH to: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib:/nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
setting interpreter of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.jlink-wrapped
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.jlink-wrapped
    libz.so.1 -> found: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib
    libjli.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
setting RPATH to: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib:/nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
setting interpreter of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.jdb-wrapped
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.jdb-wrapped
    libz.so.1 -> found: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib
    libjli.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
setting RPATH to: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib:/nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
setting interpreter of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.jshell-wrapped
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.jshell-wrapped
    libz.so.1 -> found: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib
    libjli.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
setting RPATH to: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib:/nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
setting interpreter of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.jrunscript-wrapped
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.jrunscript-wrapped
    libz.so.1 -> found: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib
    libjli.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
setting RPATH to: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib:/nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
setting interpreter of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.serialver-wrapped
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.serialver-wrapped
    libz.so.1 -> found: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib
    libjli.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
setting RPATH to: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib:/nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
setting interpreter of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.jdeprscan-wrapped
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.jdeprscan-wrapped
    libz.so.1 -> found: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib
    libjli.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
setting RPATH to: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib:/nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
setting interpreter of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.javac-wrapped
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.javac-wrapped
    libz.so.1 -> found: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib
    libjli.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
setting RPATH to: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib:/nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
setting interpreter of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.jstat-wrapped
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.jstat-wrapped
    libz.so.1 -> found: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib
    libjli.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
setting RPATH to: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib:/nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
setting interpreter of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.jarsigner-wrapped
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.jarsigner-wrapped
    libz.so.1 -> found: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib
    libjli.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
setting RPATH to: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib:/nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
setting interpreter of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.jdeps-wrapped
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.jdeps-wrapped
    libz.so.1 -> found: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib
    libjli.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
setting RPATH to: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib:/nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
setting interpreter of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.jps-wrapped
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.jps-wrapped
    libz.so.1 -> found: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib
    libjli.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
setting RPATH to: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib:/nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
setting interpreter of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.jmap-wrapped
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.jmap-wrapped
    libz.so.1 -> found: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib
    libjli.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
setting RPATH to: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib:/nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
setting interpreter of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.jconsole-wrapped
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.jconsole-wrapped
    libz.so.1 -> found: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib
    libjli.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
setting RPATH to: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib:/nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
setting interpreter of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.keytool-wrapped
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.keytool-wrapped
    libz.so.1 -> found: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib
    libjli.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
setting RPATH to: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib:/nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
setting interpreter of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.jar-wrapped
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.jar-wrapped
    libz.so.1 -> found: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib
    libjli.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
setting RPATH to: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib:/nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
setting interpreter of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.javap-wrapped
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.javap-wrapped
    libz.so.1 -> found: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib
    libjli.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
setting RPATH to: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib:/nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
setting interpreter of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.rmiregistry-wrapped
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.rmiregistry-wrapped
    libz.so.1 -> found: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib
    libjli.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
setting RPATH to: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib:/nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
setting interpreter of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.java-wrapped
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.java-wrapped
    libz.so.1 -> found: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib
    libjli.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
setting RPATH to: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib:/nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
setting interpreter of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.native-image-inspect-wrapped
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.native-image-inspect-wrapped
    libz.so.1 -> found: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib
setting RPATH to: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib
setting interpreter of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.jstatd-wrapped
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.jstatd-wrapped
    libz.so.1 -> found: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib
    libjli.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
setting RPATH to: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib:/nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
setting interpreter of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.jfr-wrapped
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.jfr-wrapped
    libz.so.1 -> found: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib
    libjli.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
setting RPATH to: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib:/nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
setting interpreter of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.jmod-wrapped
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.jmod-wrapped
    libz.so.1 -> found: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib
    libjli.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
setting RPATH to: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib:/nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
setting interpreter of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.jimage-wrapped
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.jimage-wrapped
    libz.so.1 -> found: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib
    libjli.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
setting RPATH to: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib:/nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
setting interpreter of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.jhsdb-wrapped
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/bin/.jhsdb-wrapped
    libz.so.1 -> found: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib
    libjli.so -> found: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
setting RPATH to: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib:/nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/server/libjsig.so
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/server/libjvm.so
setting interpreter of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/svm/bin/native-image
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/svm/bin/native-image
    libz.so.1 -> found: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib
setting RPATH to: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib
searching for dependencies of /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/lib/svm/builder/lib/libreporterchelper.so
auto-patchelf: 0 dependencies could not be satisfied
making symlink relative: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/include/jawt_md.h
making symlink relative: /nix/store/gc8nl1kdgcnngdvg3jjhzpllq5rpi2h1-graalvm-oracle-17/include/jni_md.h
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
Testing Jshell
Oct 21, 2026 2:59:22 PM java.util.prefs.FileSystemPreferences$1 run
INFO: Created user preferences directory.
|  Welcome to JShell -- Version 17.0.12
|  For an introduction type: /help intro

jshell> $1 ==> 2

jshell> Testing GraalVM
Hello World
Ahead-Of-Time compilation
/nix/store/an9g93vg5b02j74y38zfajswa0f10p2z-stdenv-linux/setup: line 1790:  1157 Segmentation fault         (core dumped) $out/bin/native-image -H:+ReportExceptionStackTraces -march=compatibility HelloWorld
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.8-cachyos-lto, NixOS, 26.11 (Zokor), 26.11.20261015.fe13242`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.4`
 - nixpkgs: `/nix/store/2g1ydkkflg5kl8hb1f8js0s0p9v4gl53-source`

### Notify maintainers

@bennyandresen @hlolli @glittershark @ericdallo

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/576888
