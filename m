From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-copilot-cli: 1.0.4 -> 1.0.9
Date: Fri, 27 Mar 2026 17:39:11 +0000
Message-ID: <501551.c4144209138@nixpkgs.nixlore.dev>
In-Reply-To: <501551@nixpkgs.nixlore.dev>
References: <501551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501551#issuecomment-4144209138
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
building '/nix/store/ifp4xq95i906k88dwl80brnf9bgx5jga-github-copilot-cli-1.0.9.drv'...
github-copilot-cli> Using versionCheckHook
github-copilot-cli> Running phase: unpackPhase
github-copilot-cli> unpacking source archive /nix/store/6q1r378cjcfwpfq1vxrf5lbs09d930k7-copilot-linux-x64.tar.gz
github-copilot-cli> source root is .
github-copilot-cli> setting SOURCE_DATE_EPOCH to timestamp 1773884675 of file "./copilot"
github-copilot-cli> Running phase: patchPhase
github-copilot-cli> Running phase: updateAutotoolsGnuConfigScriptsPhase
github-copilot-cli> Running phase: configurePhase
github-copilot-cli> no configure script, doing nothing
github-copilot-cli> Running phase: buildPhase
github-copilot-cli> no Makefile or custom buildPhase, doing nothing
github-copilot-cli> Running phase: installPhase
github-copilot-cli> Running phase: fixupPhase
github-copilot-cli> shrinking RPATHs of ELF executables and libraries in /nix/store/avaqswfzab9a5aa8m8g85cxc12x2716g-github-copilot-cli-1.0.9
github-copilot-cli> shrinking /nix/store/avaqswfzab9a5aa8m8g85cxc12x2716g-github-copilot-cli-1.0.9/libexec/copilot
github-copilot-cli> shrinking /nix/store/avaqswfzab9a5aa8m8g85cxc12x2716g-github-copilot-cli-1.0.9/bin/copilot
github-copilot-cli> checking for references to /build/ in /nix/store/avaqswfzab9a5aa8m8g85cxc12x2716g-github-copilot-cli-1.0.9...
github-copilot-cli> patching script interpreter paths in /nix/store/avaqswfzab9a5aa8m8g85cxc12x2716g-github-copilot-cli-1.0.9
github-copilot-cli> automatically fixing dependencies for ELF files
github-copilot-cli> {'add_existing': True,
github-copilot-cli>  'append_rpaths': [],
github-copilot-cli>  'extra_args': [],
github-copilot-cli>  'ignore_missing': [],
github-copilot-cli>  'keep_libc': False,
github-copilot-cli>  'libs': [PosixPath('/nix/store/fv820x1rylda1kfsrwfhg09m4am3dvcq-make-binary-wrapper-hook/lib'),
github-copilot-cli>           PosixPath('/nix/store/jc6kzjc5hp19570p0ihnvrnbc13jgm7f-die-hook/lib'),
github-copilot-cli>           PosixPath('/nix/store/54n7qgfjg6gijbd98gnwyw2jnf3ms1lf-auto-patchelf-hook/lib'),
github-copilot-cli>           PosixPath('/nix/store/lxd1b025gdcxpc5vwn2zjfidn2qv237k-auto-patchelf-0-unstable-2024-08-14/lib'),
github-copilot-cli>           PosixPath('/nix/store/gknk1jw10h0pswl53ps5xj06cmwza52p-binutils-wrapper-2.44/lib'),
github-copilot-cli>           PosixPath('/nix/store/i4nz07v29ksz990a5iyfmrn3j9w1b2lq-version-check-hook/lib'),
github-copilot-cli>           PosixPath('/nix/store/sj3f6y3j8m1831l0gqm1bsk1f46jzkfd-patchelf-0.15.2/lib'),
github-copilot-cli>           PosixPath('/nix/store/yshg9z9pkqqq1aidgrryn6hcmzgys2hs-update-autotools-gnu-config-scripts-hook/lib'),
github-copilot-cli>           PosixPath('/nix/store/0y5xmdb7qfvimjwbq7ibg1xdgkgjwqng-no-broken-symlinks.sh/lib'),
github-copilot-cli>           PosixPath('/nix/store/cv1d7p48379km6a85h4zp6kr86brh32q-audit-tmpdir.sh/lib'),
github-copilot-cli>           PosixPath('/nix/store/85clx3b0xkdf58jn161iy80y5223ilbi-compress-man-pages.sh/lib'),
github-copilot-cli>           PosixPath('/nix/store/p3l1a5y7nllfyrjn2krlwgcc3z0cd3fq-make-symlinks-relative.sh/lib'),
github-copilot-cli>           PosixPath('/nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh/lib'),
github-copilot-cli>           PosixPath('/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh/lib'),
github-copilot-cli>           PosixPath('/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh/lib'),
github-copilot-cli>           PosixPath('/nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh/lib'),
github-copilot-cli>           PosixPath('/nix/store/cmzya9irvxzlkh7lfy6i82gbp0saxqj3-multiple-outputs.sh/lib'),
github-copilot-cli>           PosixPath('/nix/store/x8c40nfigps493a07sdr2pm5s9j1cdc0-patch-shebangs.sh/lib'),
github-copilot-cli>           PosixPath('/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh/lib'),
github-copilot-cli>           PosixPath('/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh/lib'),
github-copilot-cli>           PosixPath('/nix/store/z7k98578dfzi6l3hsvbivzm7hfqlk0zc-set-source-date-epoch-to-latest.sh/lib'),
github-copilot-cli>           PosixPath('/nix/store/pilsssjjdxvdphlg2h19p0bfx5q0jzkn-strip.sh/lib'),
github-copilot-cli>           PosixPath('/nix/store/hb2bs5fg5wkm04x565737qd5nh2hy5nk-gcc-wrapper-15.2.0/lib'),
github-copilot-cli>           PosixPath('/nix/store/x7ikkplbrv5dlihy1bqq32gp6lilkval-binutils-wrapper-2.44/lib'),
github-copilot-cli>           PosixPath('/nix/store/ab3753m6i7isgvzphlar0a8xb84gl96i-gcc-15.2.0-lib/lib'),
github-copilot-cli>           PosixPath('/nix/store/fv820x1rylda1kfsrwfhg09m4am3dvcq-make-binary-wrapper-hook/lib'),
github-copilot-cli>           PosixPath('/nix/store/jc6kzjc5hp19570p0ihnvrnbc13jgm7f-die-hook/lib'),
github-copilot-cli>           PosixPath('/nix/store/54n7qgfjg6gijbd98gnwyw2jnf3ms1lf-auto-patchelf-hook/lib'),
github-copilot-cli>           PosixPath('/nix/store/lxd1b025gdcxpc5vwn2zjfidn2qv237k-auto-patchelf-0-unstable-2024-08-14/lib'),
github-copilot-cli>           PosixPath('/nix/store/gknk1jw10h0pswl53ps5xj06cmwza52p-binutils-wrapper-2.44/lib'),
github-copilot-cli>           PosixPath('/nix/store/i4nz07v29ksz990a5iyfmrn3j9w1b2lq-version-check-hook/lib'),
github-copilot-cli>           PosixPath('/nix/store/sj3f6y3j8m1831l0gqm1bsk1f46jzkfd-patchelf-0.15.2/lib'),
github-copilot-cli>           PosixPath('/nix/store/yshg9z9pkqqq1aidgrryn6hcmzgys2hs-update-autotools-gnu-config-scripts-hook/lib'),
github-copilot-cli>           PosixPath('/nix/store/0y5xmdb7qfvimjwbq7ibg1xdgkgjwqng-no-broken-symlinks.sh/lib'),
github-copilot-cli>           PosixPath('/nix/store/cv1d7p48379km6a85h4zp6kr86brh32q-audit-tmpdir.sh/lib'),
github-copilot-cli>           PosixPath('/nix/store/85clx3b0xkdf58jn161iy80y5223ilbi-compress-man-pages.sh/lib'),
github-copilot-cli>           PosixPath('/nix/store/p3l1a5y7nllfyrjn2krlwgcc3z0cd3fq-make-symlinks-relative.sh/lib'),
github-copilot-cli>           PosixPath('/nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh/lib'),
github-copilot-cli>           PosixPath('/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh/lib'),
github-copilot-cli>           PosixPath('/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh/lib'),
github-copilot-cli>           PosixPath('/nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh/lib'),
github-copilot-cli>           PosixPath('/nix/store/cmzya9irvxzlkh7lfy6i82gbp0saxqj3-multiple-outputs.sh/lib'),
github-copilot-cli>           PosixPath('/nix/store/x8c40nfigps493a07sdr2pm5s9j1cdc0-patch-shebangs.sh/lib'),
github-copilot-cli>           PosixPath('/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh/lib'),
github-copilot-cli>           PosixPath('/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh/lib'),
github-copilot-cli>           PosixPath('/nix/store/z7k98578dfzi6l3hsvbivzm7hfqlk0zc-set-source-date-epoch-to-latest.sh/lib'),
github-copilot-cli>           PosixPath('/nix/store/pilsssjjdxvdphlg2h19p0bfx5q0jzkn-strip.sh/lib'),
github-copilot-cli>           PosixPath('/nix/store/hb2bs5fg5wkm04x565737qd5nh2hy5nk-gcc-wrapper-15.2.0/lib'),
github-copilot-cli>           PosixPath('/nix/store/x7ikkplbrv5dlihy1bqq32gp6lilkval-binutils-wrapper-2.44/lib'),
github-copilot-cli>           PosixPath('/nix/store/ab3753m6i7isgvzphlar0a8xb84gl96i-gcc-15.2.0-lib/lib')],
github-copilot-cli>  'paths': [PosixPath('/nix/store/avaqswfzab9a5aa8m8g85cxc12x2716g-github-copilot-cli-1.0.9')],
github-copilot-cli>  'preserve_origin': False,
github-copilot-cli>  'recursive': True,
github-copilot-cli>  'runtime_dependencies': [],
github-copilot-cli>  'structured_logs': False}
github-copilot-cli> setting interpreter of /nix/store/avaqswfzab9a5aa8m8g85cxc12x2716g-github-copilot-cli-1.0.9/libexec/copilot
github-copilot-cli> searching for dependencies of /nix/store/avaqswfzab9a5aa8m8g85cxc12x2716g-github-copilot-cli-1.0.9/libexec/copilot
github-copilot-cli>     libstdc++.so.6 -> found: /nix/store/ab3753m6i7isgvzphlar0a8xb84gl96i-gcc-15.2.0-lib/lib
github-copilot-cli>     libgcc_s.so.1 -> found: /nix/store/hbnbbbx1n96v1waiiaid9fmg4li4i1kp-gcc-15.2.0-libgcc/lib
github-copilot-cli> setting RPATH to: /nix/store/ab3753m6i7isgvzphlar0a8xb84gl96i-gcc-15.2.0-lib/lib:/nix/store/hbnbbbx1n96v1waiiaid9fmg4li4i1kp-gcc-15.2.0-libgcc/lib
github-copilot-cli> setting interpreter of /nix/store/avaqswfzab9a5aa8m8g85cxc12x2716g-github-copilot-cli-1.0.9/bin/copilot
github-copilot-cli> searching for dependencies of /nix/store/avaqswfzab9a5aa8m8g85cxc12x2716g-github-copilot-cli-1.0.9/bin/copilot
github-copilot-cli> auto-patchelf: 0 dependencies could not be satisfied
github-copilot-cli> Running phase: installCheckPhase
github-copilot-cli> Executing versionCheckPhase
github-copilot-cli> Did not find version 1.0.9 in the output of the command /nix/store/avaqswfzab9a5aa8m8g85cxc12x2716g-github-copilot-cli-1.0.9/bin/copilot --version
github-copilot-cli> Failed to extract bundled package: Error: EACCES: permission denied, mkdir '"'
github-copilot-cli>     at async Object.mkdir (node:internal/fs/promises:861:10)
github-copilot-cli>     at async jh (sea-loader.js:8:54444)
github-copilot-cli>     at async Gh (sea-loader.js:8:56547) {
github-copilot-cli>   errno: -13,
github-copilot-cli>   code: 'EACCES',
github-copilot-cli>   syscall: 'mkdir',
github-copilot-cli>   path: '"'
github-copilot-cli> }
github-copilot-cli> Did not find version 1.0.9 in the output of the command /nix/store/avaqswfzab9a5aa8m8g85cxc12x2716g-github-copilot-cli-1.0.9/bin/copilot --help
github-copilot-cli> Failed to extract bundled package: Error: EACCES: permission denied, mkdir '"'
github-copilot-cli>     at async Object.mkdir (node:internal/fs/promises:861:10)
github-copilot-cli>     at async jh (sea-loader.js:8:54444)
github-copilot-cli>     at async Gh (sea-loader.js:8:56547) {
github-copilot-cli>   errno: -13,
github-copilot-cli>   code: 'EACCES',
github-copilot-cli>   syscall: 'mkdir',
github-copilot-cli>   path: '"'
github-copilot-cli> }
```
