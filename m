From: "dbreyfogle" <dbreyfogle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-copilot-cli 1.0.9 -> 1.0.12
Date: Fri, 27 Mar 2026 19:59:31 +0000
Message-ID: <504194.c4144930222@nixpkgs.nixlore.dev>
In-Reply-To: <504194@nixpkgs.nixlore.dev>
References: <504194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504194#issuecomment-4144930222
X-GitHub-Login: dbreyfogle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is built on latest master. Failure can be replicated with current version on master and latest bump without writable home directory.

Unfortunately still unable to reproduce on my end. Bumped to `1.0.12` from master without using `writableTmpDirAsHomeHook` and it ran without issues.

```
this derivation will be built:
  /nix/store/n3h3fflwb0z2arwdac3cw1scsnrz9mib-github-copilot-cli-1.0.12.drv
building '/nix/store/n3h3fflwb0z2arwdac3cw1scsnrz9mib-github-copilot-cli-1.0.12.drv'...
Using versionCheckHook
Running phase: unpackPhase
unpacking source archive /nix/store/yy761wvhd7c5sir6zl3smjgyvdiz1bn1-copilot-linux-x64.tar.gz
source root is .
setting SOURCE_DATE_EPOCH to timestamp 1774560710 of file "./copilot"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/aw605n6bsni0mbjnklrhws09v1lqjng8-github-copilot-cli-1.0.12
shrinking /nix/store/aw605n6bsni0mbjnklrhws09v1lqjng8-github-copilot-cli-1.0.12/libexec/copilot
shrinking /nix/store/aw605n6bsni0mbjnklrhws09v1lqjng8-github-copilot-cli-1.0.12/bin/copilot
checking for references to /build/ in /nix/store/aw605n6bsni0mbjnklrhws09v1lqjng8-github-copilot-cli-1.0.12...
patching script interpreter paths in /nix/store/aw605n6bsni0mbjnklrhws09v1lqjng8-github-copilot-cli-1.0.12
automatically fixing dependencies for ELF files
{'add_existing': True,
 'append_rpaths': [],
 'extra_args': [],
 'ignore_missing': [],
 'keep_libc': False,
 'libs': [PosixPath('/nix/store/fv820x1rylda1kfsrwfhg09m4am3dvcq-make-binary-wrapper-hook/lib'),
          PosixPath('/nix/store/jc6kzjc5hp19570p0ihnvrnbc13jgm7f-die-hook/lib'),
          PosixPath('/nix/store/54n7qgfjg6gijbd98gnwyw2jnf3ms1lf-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/lxd1b025gdcxpc5vwn2zjfidn2qv237k-auto-patchelf-0-unstable-2024-08-14/lib'),
          PosixPath('/nix/store/gknk1jw10h0pswl53ps5xj06cmwza52p-binutils-wrapper-2.44/lib'),
          PosixPath('/nix/store/i4nz07v29ksz990a5iyfmrn3j9w1b2lq-version-check-hook/lib'),
          PosixPath('/nix/store/sj3f6y3j8m1831l0gqm1bsk1f46jzkfd-patchelf-0.15.2/lib'),
          PosixPath('/nix/store/yshg9z9pkqqq1aidgrryn6hcmzgys2hs-update-autotools-gnu-config-scripts-hook/lib'),
          PosixPath('/nix/store/0y5xmdb7qfvimjwbq7ibg1xdgkgjwqng-no-broken-symlinks.sh/lib'),
          PosixPath('/nix/store/cv1d7p48379km6a85h4zp6kr86brh32q-audit-tmpdir.sh/lib'),
          PosixPath('/nix/store/85clx3b0xkdf58jn161iy80y5223ilbi-compress-man-pages.sh/lib'),
          PosixPath('/nix/store/p3l1a5y7nllfyrjn2krlwgcc3z0cd3fq-make-symlinks-relative.sh/lib'),
          PosixPath('/nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh/lib'),
          PosixPath('/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh/lib'),
          PosixPath('/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh/lib'),
          PosixPath('/nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh/lib'),
          PosixPath('/nix/store/cmzya9irvxzlkh7lfy6i82gbp0saxqj3-multiple-outputs.sh/lib'),
          PosixPath('/nix/store/x8c40nfigps493a07sdr2pm5s9j1cdc0-patch-shebangs.sh/lib'),
          PosixPath('/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh/lib'),
          PosixPath('/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh/lib'),
          PosixPath('/nix/store/z7k98578dfzi6l3hsvbivzm7hfqlk0zc-set-source-date-epoch-to-latest.sh/lib'),
          PosixPath('/nix/store/pilsssjjdxvdphlg2h19p0bfx5q0jzkn-strip.sh/lib'),
          PosixPath('/nix/store/hb2bs5fg5wkm04x565737qd5nh2hy5nk-gcc-wrapper-15.2.0/lib'),
          PosixPath('/nix/store/x7ikkplbrv5dlihy1bqq32gp6lilkval-binutils-wrapper-2.44/lib'),
          PosixPath('/nix/store/ab3753m6i7isgvzphlar0a8xb84gl96i-gcc-15.2.0-lib/lib'),
          PosixPath('/nix/store/fv820x1rylda1kfsrwfhg09m4am3dvcq-make-binary-wrapper-hook/lib'),
          PosixPath('/nix/store/jc6kzjc5hp19570p0ihnvrnbc13jgm7f-die-hook/lib'),
          PosixPath('/nix/store/54n7qgfjg6gijbd98gnwyw2jnf3ms1lf-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/lxd1b025gdcxpc5vwn2zjfidn2qv237k-auto-patchelf-0-unstable-2024-08-14/lib'),
          PosixPath('/nix/store/gknk1jw10h0pswl53ps5xj06cmwza52p-binutils-wrapper-2.44/lib'),
          PosixPath('/nix/store/i4nz07v29ksz990a5iyfmrn3j9w1b2lq-version-check-hook/lib'),
          PosixPath('/nix/store/sj3f6y3j8m1831l0gqm1bsk1f46jzkfd-patchelf-0.15.2/lib'),
          PosixPath('/nix/store/yshg9z9pkqqq1aidgrryn6hcmzgys2hs-update-autotools-gnu-config-scripts-hook/lib'),
          PosixPath('/nix/store/0y5xmdb7qfvimjwbq7ibg1xdgkgjwqng-no-broken-symlinks.sh/lib'),
          PosixPath('/nix/store/cv1d7p48379km6a85h4zp6kr86brh32q-audit-tmpdir.sh/lib'),
          PosixPath('/nix/store/85clx3b0xkdf58jn161iy80y5223ilbi-compress-man-pages.sh/lib'),
          PosixPath('/nix/store/p3l1a5y7nllfyrjn2krlwgcc3z0cd3fq-make-symlinks-relative.sh/lib'),
          PosixPath('/nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh/lib'),
          PosixPath('/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh/lib'),
          PosixPath('/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh/lib'),
          PosixPath('/nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh/lib'),
          PosixPath('/nix/store/cmzya9irvxzlkh7lfy6i82gbp0saxqj3-multiple-outputs.sh/lib'),
          PosixPath('/nix/store/x8c40nfigps493a07sdr2pm5s9j1cdc0-patch-shebangs.sh/lib'),
          PosixPath('/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh/lib'),
          PosixPath('/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh/lib'),
          PosixPath('/nix/store/z7k98578dfzi6l3hsvbivzm7hfqlk0zc-set-source-date-epoch-to-latest.sh/lib'),
          PosixPath('/nix/store/pilsssjjdxvdphlg2h19p0bfx5q0jzkn-strip.sh/lib'),
          PosixPath('/nix/store/hb2bs5fg5wkm04x565737qd5nh2hy5nk-gcc-wrapper-15.2.0/lib'),
          PosixPath('/nix/store/x7ikkplbrv5dlihy1bqq32gp6lilkval-binutils-wrapper-2.44/lib'),
          PosixPath('/nix/store/ab3753m6i7isgvzphlar0a8xb84gl96i-gcc-15.2.0-lib/lib')],
 'paths': [PosixPath('/nix/store/aw605n6bsni0mbjnklrhws09v1lqjng8-github-copilot-cli-1.0.12')],
 'preserve_origin': False,
 'recursive': True,
 'runtime_dependencies': [],
 'structured_logs': False}
setting interpreter of /nix/store/aw605n6bsni0mbjnklrhws09v1lqjng8-github-copilot-cli-1.0.12/libexec/copilot
searching for dependencies of /nix/store/aw605n6bsni0mbjnklrhws09v1lqjng8-github-copilot-cli-1.0.12/libexec/copilot
    libstdc++.so.6 -> found: /nix/store/ab3753m6i7isgvzphlar0a8xb84gl96i-gcc-15.2.0-lib/lib
    libgcc_s.so.1 -> found: /nix/store/hbnbbbx1n96v1waiiaid9fmg4li4i1kp-gcc-15.2.0-libgcc/lib
setting RPATH to: /nix/store/ab3753m6i7isgvzphlar0a8xb84gl96i-gcc-15.2.0-lib/lib:/nix/store/hbnbbbx1n96v1waiiaid9fmg4li4i1kp-gcc-15.2.0-libgcc/lib
setting interpreter of /nix/store/aw605n6bsni0mbjnklrhws09v1lqjng8-github-copilot-cli-1.0.12/bin/copilot
searching for dependencies of /nix/store/aw605n6bsni0mbjnklrhws09v1lqjng8-github-copilot-cli-1.0.12/bin/copilot
auto-patchelf: 0 dependencies could not be satisfied
Running phase: installCheckPhase
Executing versionCheckPhase
Successfully managed to find version 1.0.12 in the output of the command /nix/store/aw605n6bsni0mbjnklrhws09v1lqjng8-github-copilot-cli-1.0.12/bin/copilot --version
Cannot open directory /etc/ssl/certs to load OpenSSL certificates.
GitHub Copilot CLI 1.0.12.
Run 'copilot update' to check for updates.
Finished versionCheckPhase
no Makefile or custom installCheckPhase, doing nothing
/nix/store/aw605n6bsni0mbjnklrhws09v1lqjng8-github-copilot-cli-1.0.12
```
