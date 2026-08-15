From: "rsahwe" <rsahwe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: aseprite
Date: Sat, 15 Aug 2026 23:13:37 +0000
Message-ID: <553150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/553150
X-GitHub-Login: rsahwe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

NIXPKGS_ALLOW_UNFREE=1 nix build --impure nixpkgs#aseprite

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/xn2pw6iavxi75lksknbq9mi19bgrg7yg-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/b2nkw1vnkhka6b3cfdpx1r90gnjxxy3q-shared-fmt.patch
patching file CMakeLists.txt
Hunk #1 succeeded at 66 with fuzz 2.
Hunk #2 succeeded at 190 with fuzz 2 (offset 4 lines).
Hunk #3 succeeded at 230 (offset 3 lines).
patching file src/app/CMakeLists.txt
Hunk #1 succeeded at 792 with fuzz 1 (offset 38 lines).
patching file src/dio/CMakeLists.txt
patching file third_party/CMakeLists.txt
Hunk #1 succeeded at 115 (offset -2 lines).
applying patch /nix/store/p3rxc9lba7bazxnqj6rg9jfg4qihkcnl-shared-libwebp.patch
patching file CMakeLists.txt
Hunk #1 succeeded at 75 (offset -1 lines).
Hunk #2 succeeded at 384 (offset 3 lines).
patching file third_party/CMakeLists.txt
Hunk #1 succeeded at 31 (offset -2 lines).
applying patch /nix/store/7qzr3v9bsb85mnbyi2ndlps84f923lqp-shared-skia-deps.patch
patching file laf/cmake/FindSkia.cmake
patch unexpectedly ends in middle of line
Hunk #1 succeeded at 172 with fuzz 2 (offset 140 lines).
applying patch /nix/store/pwwjlj3bg70mr139hsw9qldw7s7fa8bc-shared-libjpeg-turbo.patch
patching file cmake/FindJpegTurbo.cmake
patch unexpectedly ends in middle of line
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Updating Autotools / GNU config script to a newer upstream version: ./third_party/cityhash/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./third_party/libpng/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./third_party/cityhash/config.guess
Updating Autotools / GNU config script to a newer upstream version: ./third_party/libpng/config.guess
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
cmake flags: -GNinja -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/wl8a3wzxrd3fs4lkmpqi7c2f3qq7814i-aseprite-1.3.18.1/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/wl8a3wzxrd3fs4lkmpqi7c2f3qq7814i-aseprite-1.3.18.1/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/wl8a3wzxrd3fs4lkmpqi7c2f3qq7814i-aseprite-1.3.18.1/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/wl8a3wzxrd3fs4lkmpqi7c2f3qq7814i-aseprite-1.3.18.1/share/doc/aseprite -DCMAKE_INSTALL_INFODIR=/nix/store/wl8a3wzxrd3fs4lkmpqi7c2f3qq7814i-aseprite-1.3.18.1/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/wl8a3wzxrd3fs4lkmpqi7c2f3qq7814i-aseprite-1.3.18.1/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/wl8a3wzxrd3fs4lkmpqi7c2f3qq7814i-aseprite-1.3.18.1/include -DCMAKE_INSTALL_SBINDIR=/nix/store/wl8a3wzxrd3fs4lkmpqi7c2f3qq7814i-aseprite-1.3.18.1/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/wl8a3wzxrd3fs4lkmpqi7c2f3qq7814i-aseprite-1.3.18.1/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/wl8a3wzxrd3fs4lkmpqi7c2f3qq7814i-aseprite-1.3.18.1/lib -DCMAKE_STRIP=/nix/store/xy32w323i90dlgscl5zbac0dyvgk7lig-clang-wrapper-21.1.8/bin/strip -DCMAKE_RANLIB=/nix/store/xy32w323i90dlgscl5zbac0dyvgk7lig-clang-wrapper-21.1.8/bin/ranlib -DCMAKE_AR=/nix/store/xy32w323i90dlgscl5zbac0dyvgk7lig-clang-wrapper-21.1.8/bin/ar -DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_INSTALL_PREFIX=/nix/store/wl8a3wzxrd3fs4lkmpqi7c2f3qq7814i-aseprite-1.3.18.1 -DENABLE_DESKTOP_INTEGRATION=ON -DENABLE_UPDATER=OFF -DUSE_SHARED_CMARK=ON -DUSE_SHARED_CURL=ON -DUSE_SHARED_FMT=ON -DUSE_SHARED_FREETYPE=ON -DUSE_SHARED_GIFLIB=ON -DUSE_SHARED_HARFBUZZ=ON -DUSE_SHARED_LIBPNG=ON -DUSE_SHARED_PIXMAN=ON -DUSE_SHARED_TINYXML=OFF -DUSE_SHARED_WEBP=ON -DUSE_SHARED_ZLIB=ON -DENABLE_CAT=OFF -DENABLE_CPIO=OFF -DENABLE_TAR=OFF -DLAF_BACKEND=skia -DLAF_WITH_EXAMPLES=OFF -DSKIA_DIR=/nix/store/j7bdwgc4i3mgbdgizasjasix6zgkqx7c-skia-aseprite-m124-08a5439a6b -DSKIA_LIBRARY_DIR=/nix/store/j7bdwgc4i3mgbdgizasjasix6zgkqx7c-skia-aseprite-m124-08a5439a6b/lib
-- The C compiler identification is Clang 21.1.8
-- The CXX compiler identification is Clang 21.1.8
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/xy32w323i90dlgscl5zbac0dyvgk7lig-clang-wrapper-21.1.8/bin/clang - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/xy32w323i90dlgscl5zbac0dyvgk7lig-clang-wrapper-21.1.8/bin/clang++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Could NOT find CCache (missing: CCache_EXECUTABLE) 
-- Found ZLIB: /nix/store/zks9mfsn4rqr6z9g6pcj2xqzcsplj0nb-zlib-1.3.2/lib/libz.so (found version "1.3.2")
-- Found PNG: /nix/store/r5v7743c48hj7n38m8yxyq36a754x4vl-libpng-apng-1.6.58/lib/libpng.so (found version "1.6.58")
-- Found Freetype: /nix/store/5gazxn5x85bkqjxcnwzkzn0yps81fqal-freetype-2.14.3/lib/libfreetype.so (found version "2.14.3")
-- Checking for module 'harfbuzz>=0.9.7'
--   Found harfbuzz, version 13.2.1
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
-- Found HarfBuzz: /nix/store/zsddj67sr11gnq8lm370shjr2nxqdfa5-harfbuzz-13.2.1-dev/include/harfbuzz
-- Found GIF: /nix/store/72qimgkjqnrjvvmmv0z69j6mqy3ahm2f-giflib-6.1.3/lib/libgif.so (found version "6.1.3")
-- Found CURL: /nix/store/42ixphp7ffr0vc2pn0pwsmd28igrd0fh-curl-8.21.0/lib/libcurl.so (found version "8.21.0")
-- Found ZLIB: /nix/store/zks9mfsn4rqr6z9g6pcj2xqzcsplj0nb-zlib-1.3.2/lib/libz.so (found suitable version "1.3.2", minimum required is "1.2.1")
-- Performing Test HAVE_DIRENT_H
-- Performing Test HAVE_DIRENT_H - Success
-- Looking for include file sys/types.h
-- Looking for include file sys/types.h - found
-- Looking for include files sys/types.h, acl/libacl.h
-- Looking for include files sys/types.h, acl/libacl.h - not found
-- Looking for include files sys/types.h, attr/xattr.h
-- Looking for include files sys/types.h, attr/xattr.h - not found
-- Looking for include files sys/types.h, ctype.h
-- Looking for include files sys/types.h, ctype.h - found
-- Looking for 3 include files sys/types.h, ..., copyfile.h
-- Looking for 3 include files sys/types.h, ..., copyfile.h - not found
-- Looking for 3 include files sys/types.h, ..., direct.h
-- Looking for 3 include files sys/types.h, ..., direct.h - not found
-- Looking for 3 include files sys/types.h, ..., dlfcn.h
-- Looking for 3 include files sys/types.h, ..., dlfcn.h - found
-- Looking for 4 include files sys/types.h, ..., errno.h
-- Looking for 4 include files sys/types.h, ..., errno.h - found
-- Looking for 5 include files sys/types.h, ..., ext2fs/ext2_fs.h
-- Looking for 5 include files sys/types.h, ..., ext2fs/ext2_fs.h - not found
-- Performing Test HAVE_WORKING_EXT2_IOC_GETFLAGS
-- Performing Test HAVE_WORKING_EXT2_IOC_GETFLAGS - Failed
-- Looking for 5 include files sys/types.h, ..., fcntl.h
-- Looking for 5 include files sys/types.h, ..., fcntl.h - found
-- Looking for 6 include files sys/types.h, ..., fnmatch.h
-- Looking for 6 include files sys/types.h, ..., fnmatch.h - found
-- Looking for 7 include files sys/types.h, ..., grp.h
-- Looking for 7 include files sys/types.h, ..., grp.h - found
-- Looking for 8 include files sys/types.h, ..., inttypes.h
-- Looking for 8 include files sys/types.h, ..., inttypes.h - found
-- Looking for 9 include files sys/types.h, ..., io.h
-- Looking for 9 include files sys/types.h, ..., io.h - not found
-- Looking for 9 include files sys/types.h, ..., langinfo.h
-- Looking for 9 include files sys/types.h, ..., langinfo.h - found
-- Looking for 10 include files sys/types.h, ..., limits.h
-- Looking for 10 include files sys/types.h, ..., limits.h - found
-- Looking for 11 include files sys/types.h, ..., linux/types.h
-- Looking for 11 include files sys/types.h, ..., linux/types.h - found
-- Looking for 12 include files sys/types.h, ..., linux/fiemap.h
-- Looking for 12 include files sys/types.h, ..., linux/fiemap.h - found
-- Looking for 13 include files sys/types.h, ..., linux/fs.h
-- Looking for 13 include files sys/types.h, ..., linux/fs.h - found
-- Performing Test HAVE_WORKING_FS_IOC_GETFLAGS
-- Performing Test HAVE_WORKING_FS_IOC_GETFLAGS - Success
-- Looking for 14 include files sys/types.h, ..., linux/magic.h
-- Looking for 14 include files sys/types.h, ..., linux/magic.h - found
-- Looking for 15 include files sys/types.h, ..., locale.h
-- Looking for 15 include files sys/types.h, ..., locale.h - found
-- Looking for 16 include files sys/types.h, ..., membership.h
-- Looking for 16 include files sys/types.h, ..., membership.h - not found
-- Looking for 16 include files sys/types.h, ..., memory.h
-- Looking for 16 include files sys/types.h, ..., memory.h - found
-- Looking for 17 include files sys/types.h, ..., paths.h
-- Looking for 17 include files sys/types.h, ..., paths.h - found
-- Looking for 18 include files sys/types.h, ..., poll.h
-- Looking for 18 include files sys/types.h, ..., poll.h - found
-- Looking for 19 include files sys/types.h, ..., process.h
-- Looking for 19 include files sys/types.h, ..., process.h - not found
-- Looking for 19 include files sys/types.h, ..., pthread.h
-- Looking for 19 include files sys/types.h, ..., pthread.h - found
-- Looking for 20 include files sys/types.h, ..., pwd.h
-- Looking for 20 include files sys/types.h, ..., pwd.h - found
-- Looking for 21 include files sys/types.h, ..., readpassphrase.h
-- Looking for 21 include files sys/types.h, ..., readpassphrase.h - not found
-- Looking for 21 include files sys/types.h, ..., regex.h
-- Looking for 21 include files sys/types.h, ..., regex.h - found
-- Looking for 22 include files sys/types.h, ..., signal.h
-- Looking for 22 include files sys/types.h, ..., signal.h - found
-- Looking for 23 include files sys/types.h, ..., spawn.h
-- Looking for 23 include files sys/types.h, ..., spawn.h - found
-- Looking for 24 include files sys/types.h, ..., stdarg.h
-- Looking for 24 include files sys/types.h, ..., stdarg.h - found
-- Looking for 25 include files sys/types.h, ..., stdint.h
-- Looking for 25 include files sys/types.h, ..., stdint.h - found
-- Looking for 26 include files sys/types.h, ..., stdlib.h
-- Looking for 26 include files sys/types.h, ..., stdlib.h - found
-- Looking for 27 include files sys/types.h, ..., string.h
-- Looking for 27 include files sys/types.h, ..., string.h - found
-- Looking for 28 include files sys/types.h, ..., strings.h
-- Looking for 28 include files sys/types.h, ..., strings.h - found
-- Looking for 29 include files sys/types.h, ..., sys/acl.h
-- Looking for 29 include files sys/types.h, ..., sys/acl.h - not found
-- Looking for 29 include files sys/types.h, ..., sys/cdefs.h
-- Looking for 29 include files sys/types.h, ..., sys/cdefs.h - found
-- Looking for 30 include files sys/types.h, ..., sys/extattr.h
-- Looking for 30 include files sys/types.h, ..., sys/extattr.h - not found
-- Looking for 30 include files sys/types.h, ..., sys/ioctl.h
-- Looking for 30 include files sys/types.h, ..., sys/ioctl.h - found
-- Looking for 31 include files sys/types.h, ..., sys/mkdev.h
-- Looking for 31 include files sys/types.h, ..., sys/mkdev.h - not found
-- Looking for 31 include files sys/types.h, ..., sys/mount.h
-- Looking for 31 include files sys/types.h, ..., sys/mount.h - found
-- Looking for 32 include files sys/types.h, ..., sys/param.h
-- Looking for 32 include files sys/types.h, ..., sys/param.h - found
-- Looking for 33 include files sys/types.h, ..., sys/poll.h
-- Looking for 33 include files sys/types.h, ..., sys/poll.h - found
-- Looking for 34 include files sys/types.h, ..., sys/richacl.h
-- Looking for 34 include files sys/types.h, ..., sys/richacl.h - not found
-- Looking for 34 include files sys/types.h, ..., sys/select.h
-- Looking for 34 include files sys/types.h, ..., sys/select.h - found
-- Looking for 35 include files sys/types.h, ..., sys/stat.h
-- Looking for 35 include files sys/types.h, ..., sys/stat.h - found
-- Looking for 36 include files sys/types.h, ..., sys/statfs.h
-- Looking for 36 include files sys/types.h, ..., sys/statfs.h - found
-- Looking for 37 include files sys/types.h, ..., sys/statvfs.h
-- Looking for 37 include files sys/types.h, ..., sys/statvfs.h - found
-- Looking for 38 include files sys/types.h, ..., sys/sysmacros.h
-- Looking for 38 include files sys/types.h, ..., sys/sysmacros.h - found
-- Looking for 39 include files sys/types.h, ..., sys/time.h
-- Looking for 39 include files sys/types.h, ..., sys/time.h - found
-- Looking for 40 include files sys/types.h, ..., sys/utime.h
-- Looking for 40 include files sys/types.h, ..., sys/utime.h - not found
-- Looking for 40 include files sys/types.h, ..., sys/utsname.h
-- Looking for 40 include files sys/types.h, ..., sys/utsname.h - found
-- Looking for 41 include files sys/types.h, ..., sys/vfs.h
-- Looking for 41 include files sys/types.h, ..., sys/vfs.h - found
-- Looking for 42 include files sys/types.h, ..., sys/wait.h
-- Looking for 42 include files sys/types.h, ..., sys/wait.h - found
-- Looking for 43 include files sys/types.h, ..., sys/xattr.h
-- Looking for 43 include files sys/types.h, ..., sys/xattr.h - found
-- Looking for 44 include files sys/types.h, ..., time.h
-- Looking for 44 include files sys/types.h, ..., time.h - found
-- Looking for 45 include files sys/types.h, ..., unistd.h
-- Looking for 45 include files sys/types.h, ..., unistd.h - found
-- Looking for 46 include files sys/types.h, ..., utime.h
-- Looking for 46 include files sys/types.h, ..., utime.h - found
-- Looking for 47 include files sys/types.h, ..., wchar.h
-- Looking for 47 include files sys/types.h, ..., wchar.h - found
-- Looking for 48 include files sys/types.h, ..., wctype.h
-- Looking for 48 include files sys/types.h, ..., wctype.h - found
-- Looking for 49 include files sys/types.h, ..., windows.h
-- Looking for 49 include files sys/types.h, ..., windows.h - not found
-- Looking for 49 include files sys/types.h, ..., wincrypt.h
-- Looking for 49 include files sys/types.h, ..., wincrypt.h - not found
-- Looking for 49 include files sys/types.h, ..., winioctl.h
-- Looking for 49 include files sys/types.h, ..., winioctl.h - not found
-- Performing Test SAFE_TO_DEFINE_EXTENSIONS
-- Performing Test SAFE_TO_DEFINE_EXTENSIONS - Success
-- Found OpenSSL: /nix/store/1mf3lj0mldr8732yvzjc12fig2407b3d-openssl-3.6.3/lib/libcrypto.so (found version "3.6.3")
-- Looking for 49 include files sys/types.h, ..., openssl/evp.h
-- Looking for 49 include files sys/types.h, ..., openssl/evp.h - found
-- Looking for PKCS5_PBKDF2_HMAC_SHA1
-- Looking for PKCS5_PBKDF2_HMAC_SHA1 - found
-- Looking for regcomp
-- Looking for regcomp - found
-- Looking for _CrtSetReportMode
-- Looking for _CrtSetReportMode - not found
-- Looking for arc4random_buf
-- Looking for arc4random_buf - found
-- Looking for chown
-- Looking for chown - found
-- Looking for chroot
-- Looking for chroot - found
-- Looking for ctime_r
-- Looking for ctime_r - found
-- Looking for fchdir
-- Looking for fchdir - found
-- Looking for fchmod
-- Looking for fchmod - found
-- Looking for fchown
-- Looking for fchown - found
-- Looking for fcntl
-- Looking for fcntl - found
-- Looking for fdopendir
-- Looking for fdopendir - found
-- Looking for fnmatch
-- Looking for fnmatch - found
-- Looking for fork
-- Looking for fork - found
-- Looking for fstat
-- Looking for fstat - found
-- Looking for fstatat
-- Looking for fstatat - found
-- Looking for fstatfs
-- Looking for fstatfs - found
-- Looking for fstatvfs
-- Looking for fstatvfs - found
-- Looking for ftruncate
-- Looking for ftruncate - found
-- Looking for futimens
-- Looking for futimens - found
-- Looking for futimes
-- Looking for futimes - found
-- Looking for futimesat
-- Looking for futimesat - found
-- Looking for geteuid
-- Looking for geteuid - found
-- Looking for getgrgid_r
-- Looking for getgrgid_r - found
-- Looking for getgrnam_r
-- Looking for getgrnam_r - found
-- Looking for getline
-- Looking for getline - found
-- Looking for getpwnam_r
-- Looking for getpwnam_r - found
-- Looking for getpwuid_r
-- Looking for getpwuid_r - found
-- Looking for getpid
-- Looking for getpid - found
-- Looking for getvfsbyname
-- Looking for getvfsbyname - not found
-- Looking for gmtime_r
-- Looking for gmtime_r - found
-- Looking for lchflags
-- Looking for lchflags - not found
-- Looking for lchmod
-- Looking for lchmod - found
-- Looking for lchown
-- Looking for lchown - found
-- Looking for link
-- Looking for link - found
-- Looking for linkat
-- Looking for linkat - found
-- Looking for localtime_r
-- Looking for localtime_r - found
-- Looking for lstat
-- Looking for lstat - found
-- Looking for lutimes
-- Looking for lutimes - found
-- Looking for mbrtowc
-- Looking for mbrtowc - found
-- Looking for memmove
-- Looking for memmove - found
-- Looking for mkdir
-- Looking for mkdir - found
-- Looking for mkfifo
-- Looking for mkfifo - found
-- Looking for mknod
-- Looking for mknod - found
-- Looking for mkstemp
-- Looking for mkstemp - found
-- Looking for nl_langinfo
-- Looking for nl_langinfo - found
-- Looking for openat
-- Looking for openat - found
-- Looking for pipe
-- Looking for pipe - found
-- Looking for poll
-- Looking for poll - found
-- Looking for posix_spawnp
-- Looking for posix_spawnp - found
-- Looking for readlink
-- Looking for readlink - found
-- Looking for readpassphrase
-- Looking for readpassphrase - not found
-- Looking for select
-- Looking for select - found
-- Looking for setenv
-- Looking for setenv - found
-- Looking for setlocale
-- Looking for setlocale - found
-- Looking for sigaction
-- Looking for sigaction - found
-- Looking for statfs
-- Looking for statfs - found
-- Looking for statvfs
-- Looking for statvfs - found
-- Looking for strchr
-- Looking for strchr - found
-- Looking for strdup
-- Looking for strdup - found
-- Looking for strerror
-- Looking for strerror - found
-- Looking for strncpy_s
-- Looking for strncpy_s - not found
-- Looking for strnlen
-- Looking for strnlen - found
-- Looking for strrchr
-- Looking for strrchr - found
-- Looking for symlink
-- Looking for symlink - found
-- Looking for sysconf
-- Looking for sysconf - found
-- Looking for tcgetattr
-- Looking for tcgetattr - found
-- Looking for tcsetattr
-- Looking for tcsetattr - found
-- Looking for timegm
-- Looking for timegm - found
-- Looking for tzset
-- Looking for tzset - found
-- Looking for unlinkat
-- Looking for unlinkat - found
-- Looking for unsetenv
-- Looking for unsetenv - found
-- Looking for utime
-- Looking for utime - found
-- Looking for utimes
-- Looking for utimes - found
-- Looking for utimensat
-- Looking for utimensat - found
-- Looking for vfork
-- Looking for vfork - found
-- Looking for wcrtomb
-- Looking for wcrtomb - found
-- Looking for wcscmp
-- Looking for wcscmp - found
-- Looking for wctomb
-- Looking for wctomb - found
-- Looking for _fseeki64
-- Looking for _fseeki64 - not found
-- Looking for _get_timezone
-- Looking for _get_timezone - not found
-- Looking for ctime_s
-- Looking for ctime_s - not found
-- Looking for gmtime_s
-- Looking for gmtime_s - not found
-- Looking for localtime_s
-- Looking for localtime_s - not found
-- Looking for _mkgmtime
-- Looking for _mkgmtime - not found
-- Looking for cygwin_conv_path
-- Looking for cygwin_conv_path - not found
-- Looking for fseeko
-- Looking for fseeko - found
-- Looking for strerror_r
-- Looking for strerror_r - found
-- Looking for strftime
-- Looking for strftime - found
-- Looking for vprintf
-- Looking for vprintf - found
-- Looking for wmemcmp
-- Looking for wmemcmp - found
-- Looking for wmemcpy
-- Looking for wmemcpy - found
-- Looking for wmemmove
-- Looking for wmemmove - found
-- Performing Test HAVE_STRUCT_VFSCONF
-- Performing Test HAVE_STRUCT_VFSCONF - Failed
-- Performing Test HAVE_STRUCT_XVFSCONF
-- Performing Test HAVE_STRUCT_XVFSCONF - Failed
-- Performing Test HAVE_STRUCT_STATFS
-- Performing Test HAVE_STRUCT_STATFS - Failed
-- Performing Test HAVE_READDIR_R
-- Performing Test HAVE_READDIR_R - Success
-- Performing Test HAVE_DIRFD
-- Performing Test HAVE_DIRFD - Success
-- Performing Test HAVE_READLINKAT
-- Performing Test HAVE_READLINKAT - Success
-- Performing Test MAJOR_IN_MKDEV
-- Performing Test MAJOR_IN_MKDEV - Failed
-- Performing Test MAJOR_IN_SYSMACROS
-- Performing Test MAJOR_IN_SYSMACROS - Success
-- Looking for EFTYPE
-- Looking for EFTYPE - not found
-- Looking for EILSEQ
-- Looking for EILSEQ - found
-- Looking for D_MD_ORDER
-- Looking for D_MD_ORDER - not found
-- Looking for INT32_MAX
-- Looking for INT32_MAX - found
-- Looking for INT32_MIN
-- Looking for INT32_MIN - found
-- Looking for INT64_MAX
-- Looking for INT64_MAX - found
-- Looking for INT64_MIN
-- Looking for INT64_MIN - found
-- Looking for INTMAX_MAX
-- Looking for INTMAX_MAX - found
-- Looking for INTMAX_MIN
-- Looking for INTMAX_MIN - found
-- Looking for UINT32_MAX
-- Looking for UINT32_MAX - found
-- Looking for UINT64_MAX
-- Looking for UINT64_MAX - found
-- Looking for UINTMAX_MAX
-- Looking for UINTMAX_MAX - found
-- Looking for SIZE_MAX
-- Looking for SIZE_MAX - found
-- Looking for SSIZE_MAX
-- Looking for SSIZE_MAX - found
-- Performing Test HAVE_STRUCT_TM_TM_GMTOFF
-- Performing Test HAVE_STRUCT_TM_TM_GMTOFF - Success
-- Performing Test HAVE_STRUCT_TM___TM_GMTOFF
-- Performing Test HAVE_STRUCT_TM___TM_GMTOFF - Failed
-- Performing Test HAVE_STRUCT_STAT_ST_BIRTHTIME
-- Performing Test HAVE_STRUCT_STAT_ST_BIRTHTIME - Failed
-- Performing Test HAVE_STRUCT_STAT_ST_BIRTHTIMESPEC_TV_NSEC
-- Performing Test HAVE_STRUCT_STAT_ST_BIRTHTIMESPEC_TV_NSEC - Failed
-- Performing Test HAVE_STRUCT_STAT_ST_MTIMESPEC_TV_NSEC
-- Performing Test HAVE_STRUCT_STAT_ST_MTIMESPEC_TV_NSEC - Failed
-- Performing Test HAVE_STRUCT_STAT_ST_MTIM_TV_NSEC
-- Performing Test HAVE_STRUCT_STAT_ST_MTIM_TV_NSEC - Success
-- Performing Test HAVE_STRUCT_STAT_ST_MTIME_N
-- Performing Test HAVE_STRUCT_STAT_ST_MTIME_N - Failed
-- Performing Test HAVE_STRUCT_STAT_ST_UMTIME
-- Performing Test HAVE_STRUCT_STAT_ST_UMTIME - Failed
-- Performing Test HAVE_STRUCT_STAT_ST_MTIME_USEC
-- Performing Test HAVE_STRUCT_STAT_ST_MTIME_USEC - Failed
-- Performing Test HAVE_STRUCT_STAT_ST_BLKSIZE
-- Performing Test HAVE_STRUCT_STAT_ST_BLKSIZE - Success
-- Performing Test HAVE_STRUCT_STAT_ST_FLAGS
-- Performing Test HAVE_STRUCT_STAT_ST_FLAGS - Failed
-- Performing Test HAVE_STRUCT_STATVFS_F_IOSIZE
-- Performing Test HAVE_STRUCT_STATVFS_F_IOSIZE - Failed
-- Looking for stddef.h
-- Looking for stddef.h - found
-- Check size of short
-- Check size of short - done
-- Check size of int
-- Check size of int - done
-- Check size of unsigned short
-- Check size of unsigned short - done
-- Check size of unsigned
-- Check size of unsigned - done
-- Check size of __int64
-- Check size of __int64 - failed
-- Check size of unsigned __int64
-- Check size of unsigned __int64 - failed
-- Check size of int16_t
-- Check size of int16_t - done
-- Check size of int32_t
-- Check size of int32_t - done
-- Check size of int64_t
-- Check size of int64_t - done
-- Check size of intmax_t
-- Check size of intmax_t - done
-- Check size of uint8_t
-- Check size of uint8_t - done
-- Check size of uint16_t
-- Check size of uint16_t - done
-- Check size of uint32_t
-- Check size of uint32_t - done
-- Check size of uint64_t
-- Check size of uint64_t - done
-- Check size of uintmax_t
-- Check size of uintmax_t - done
-- Check size of dev_t
-- Check size of dev_t - done
-- Check size of gid_t
-- Check size of gid_t - done
-- Check size of id_t
-- Check size of id_t - done
-- Check size of mode_t
-- Check size of mode_t - done
-- Check size of off_t
-- Check size of off_t - done
-- Check size of size_t
-- Check size of size_t - done
-- Check size of ssize_t
-- Check size of ssize_t - done
-- Check size of uid_t
-- Check size of uid_t - done
-- Check size of pid_t
-- Check size of pid_t - done
-- Check size of intptr_t
-- Check size of intptr_t - done
-- Check size of uintptr_t
-- Check size of uintptr_t - done
-- Check size of wchar_t
-- Check size of wchar_t - done
-- Checking _FILE_OFFSET_BITS for large files
-- Checking _FILE_OFFSET_BITS for large files - not needed
-- Looking for setxattr in attr
-- Looking for setxattr in attr - not found
-- Looking for setxattr in gnu
-- Looking for setxattr in gnu - not found
-- Looking for EXTATTR_NAMESPACE_USER
-- Looking for EXTATTR_NAMESPACE_USER - not found
-- Looking for XATTR_NOFOLLOW
-- Looking for XATTR_NOFOLLOW - not found
-- Looking for fgetxattr
-- Looking for fgetxattr - found
-- Looking for flistxattr
-- Looking for flistxattr - found
-- Looking for fsetxattr
-- Looking for fsetxattr - found
-- Looking for getxattr
-- Looking for getxattr - found
-- Looking for lgetxattr
-- Looking for lgetxattr - found
-- Looking for listxattr
-- Looking for listxattr - found
-- Looking for llistxattr
-- Looking for llistxattr - found
-- Looking for lsetxattr
-- Looking for lsetxattr - found
-- Extended attributes support: Linux
-- Looking for acl
-- Looking for acl - not found
-- Looking for facl
-- Looking for facl - not found
-- Looking for acl_get_file in acl
-- Looking for acl_get_file in acl - not found
-- Performing Test HAVE_ACL_T
-- Performing Test HAVE_ACL_T - Failed
-- Performing Test HAVE_ACL_ENTRY_T
-- Performing Test HAVE_ACL_ENTRY_T - Failed
-- Performing Test HAVE_ACL_PERMSET_T
-- Performing Test HAVE_ACL_PERMSET_T - Failed
-- Performing Test HAVE_ACL_TAG_T
-- Performing Test HAVE_ACL_TAG_T - Failed
-- Looking for richacl_get_file in richacl
-- Looking for richacl_get_file in richacl - not found
-- Performing Test HAVE_STRUCT_RICHACE
-- Performing Test HAVE_STRUCT_RICHACE - Failed
-- Performing Test HAVE_STRUCT_RICHACL
-- Performing Test HAVE_STRUCT_RICHACL - Failed
-- ACL support: none
-- Checking support for ARCHIVE_CRYPTO_MD5_LIBC
-- Checking support for ARCHIVE_CRYPTO_MD5_LIBC -- not found
-- Checking support for ARCHIVE_CRYPTO_RMD160_LIBC
-- Checking support for ARCHIVE_CRYPTO_RMD160_LIBC -- not found
-- Checking support for ARCHIVE_CRYPTO_SHA1_LIBC
-- Checking support for ARCHIVE_CRYPTO_SHA1_LIBC -- not found
-- Checking support for ARCHIVE_CRYPTO_SHA256_LIBC
-- Checking support for ARCHIVE_CRYPTO_SHA256_LIBC -- not found
-- Checking support for ARCHIVE_CRYPTO_SHA384_LIBC
-- Checking support for ARCHIVE_CRYPTO_SHA384_LIBC -- not found
-- Checking support for ARCHIVE_CRYPTO_SHA512_LIBC
-- Checking support for ARCHIVE_CRYPTO_SHA512_LIBC -- not found
-- Checking support for ARCHIVE_CRYPTO_SHA256_LIBC2
-- Checking support for ARCHIVE_CRYPTO_SHA256_LIBC2 -- not found
-- Checking support for ARCHIVE_CRYPTO_SHA384_LIBC2
-- Checking support for ARCHIVE_CRYPTO_SHA384_LIBC2 -- not found
-- Checking support for ARCHIVE_CRYPTO_SHA512_LIBC2
-- Checking support for ARCHIVE_CRYPTO_SHA512_LIBC2 -- not found
-- Checking support for ARCHIVE_CRYPTO_SHA256_LIBC3
-- Checking support for ARCHIVE_CRYPTO_SHA256_LIBC3 -- not found
-- Checking support for ARCHIVE_CRYPTO_SHA384_LIBC3
-- Checking support for ARCHIVE_CRYPTO_SHA384_LIBC3 -- not found
-- Checking support for ARCHIVE_CRYPTO_SHA512_LIBC3
-- Checking support for ARCHIVE_CRYPTO_SHA512_LIBC3 -- not found
-- Checking support for ARCHIVE_CRYPTO_MD5_LIBSYSTEM
-- Checking support for ARCHIVE_CRYPTO_MD5_LIBSYSTEM -- not found
-- Checking support for ARCHIVE_CRYPTO_SHA1_LIBSYSTEM
-- Checking support for ARCHIVE_CRYPTO_SHA1_LIBSYSTEM -- not found
-- Checking support for ARCHIVE_CRYPTO_SHA256_LIBSYSTEM
-- Checking support for ARCHIVE_CRYPTO_SHA256_LIBSYSTEM -- not found
-- Checking support for ARCHIVE_CRYPTO_SHA384_LIBSYSTEM
-- Checking support for ARCHIVE_CRYPTO_SHA384_LIBSYSTEM -- not found
-- Checking support for ARCHIVE_CRYPTO_SHA512_LIBSYSTEM
-- Checking support for ARCHIVE_CRYPTO_SHA512_LIBSYSTEM -- not found
-- Checking support for ARCHIVE_CRYPTO_MD5_OPENSSL
-- Checking support for ARCHIVE_CRYPTO_MD5_OPENSSL -- found
-- Checking support for ARCHIVE_CRYPTO_RMD160_OPENSSL
-- Checking support for ARCHIVE_CRYPTO_RMD160_OPENSSL -- found
-- Checking support for ARCHIVE_CRYPTO_SHA1_OPENSSL
-- Checking support for ARCHIVE_CRYPTO_SHA1_OPENSSL -- found
-- Checking support for ARCHIVE_CRYPTO_SHA256_OPENSSL
-- Checking support for ARCHIVE_CRYPTO_SHA256_OPENSSL -- found
-- Checking support for ARCHIVE_CRYPTO_SHA384_OPENSSL
-- Checking support for ARCHIVE_CRYPTO_SHA384_OPENSSL -- found
-- Checking support for ARCHIVE_CRYPTO_SHA512_OPENSSL
-- Checking support for ARCHIVE_CRYPTO_SHA512_OPENSSL -- found
-- Performing Test HAVE_VISIBILITY_ATTR
-- Performing Test HAVE_VISIBILITY_ATTR - Success
-- Performing Test HAVE_BUILTIN_EXPECT
-- Performing Test HAVE_BUILTIN_EXPECT - Success
-- Found ZLIB: /nix/store/zks9mfsn4rqr6z9g6pcj2xqzcsplj0nb-zlib-1.3.2/lib/libz.so (found version "1.3.2")
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Looking for include file xcb/xcb.h
-- Looking for include file xcb/xcb.h - found
-- Looking for include file png.h
-- Looking for include file png.h - found
-- Looking for sched_yield
-- Looking for sched_yield - found
-- Performing Test HAVE_SYSTEM
-- Performing Test HAVE_SYSTEM - Success
-- Found X11: /nix/store/0hzdj9d1amf1ydaqpq8yax3fl02gig8r-xorgproto-2025.1/include
-- Looking for XOpenDisplay in /nix/store/62qx8cgv8h24cq4vgh5ipyflwg1naykl-libx11-1.8.13/lib/libX11.so;/nix/store/whs9idvicsc1zi5553xsb06795nzgi4g-libxext-1.3.7/lib/libXext.so
-- Looking for XOpenDisplay in /nix/store/62qx8cgv8h24cq4vgh5ipyflwg1naykl-libx11-1.8.13/lib/libX11.so;/nix/store/whs9idvicsc1zi5553xsb06795nzgi4g-libxext-1.3.7/lib/libXext.so - found
-- Looking for gethostbyname
-- Looking for gethostbyname - found
-- Looking for connect
-- Looking for connect - found
-- Looking for remove
-- Looking for remove - found
-- Looking for shmat
-- Looking for shmat - found
-- Looking for XOpenIM in X11
-- Looking for XOpenIM in X11 - found
-- laf backend: skia
-- laf zlib: /nix/store/zks9mfsn4rqr6z9g6pcj2xqzcsplj0nb-zlib-1.3.2/lib/libz.so
-- laf libpng: /nix/store/r5v7743c48hj7n38m8yxyq36a754x4vl-libpng-apng-1.6.58/lib/libpng.so;/nix/store/zks9mfsn4rqr6z9g6pcj2xqzcsplj0nb-zlib-1.3.2/lib/libz.so
-- laf pixman: /nix/store/7lwzk9b6030k49f0pfgwk8qapd7nmkjh-pixman-0.46.4/lib/libpixman-1.so
-- laf freetype: /nix/store/5gazxn5x85bkqjxcnwzkzn0yps81fqal-freetype-2.14.3/lib/libfreetype.so
-- laf harfbuzz: /nix/store/2gc9jsd4g7g48ppp6iizd3jy4p64wg9c-harfbuzz-13.2.1/lib/libharfbuzz.so
-- skia dir: /nix/store/j7bdwgc4i3mgbdgizasjasix6zgkqx7c-skia-aseprite-m124-08a5439a6b
-- skia library: /nix/store/j7bdwgc4i3mgbdgizasjasix6zgkqx7c-skia-aseprite-m124-08a5439a6b/lib/libskia.a
-- skia library dir: /nix/store/j7bdwgc4i3mgbdgizasjasix6zgkqx7c-skia-aseprite-m124-08a5439a6b/lib
-- aseprite giflib: /nix/store/72qimgkjqnrjvvmmv0z69j6mqy3ahm2f-giflib-6.1.3/lib/libgif.so
-- aseprite libwebp: /nix/store/ywdnldi6bs71f3nka6fzgh4hq4hcswbm-libwebp-1.6.0/lib/libwebp.so;/nix/store/ywdnldi6bs71f3nka6fzgh4hq4hcswbm-libwebp-1.6.0/lib/libwebpdemux.so;/nix/store/ywdnldi6bs71f3nka6fzgh4hq4hcswbm-libwebp-1.6.0/lib/libwebpmux.so
-- aseprite libjpeg-turbo: /nix/store/c6dz02sxdl4ac09kc0lgcarsi5wbjymf-libjpeg-turbo-3.1.4.1/lib/libjpeg.so
-- Configuring done (66.7s)
-- Generating done (0.1s)
[33mCMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_EXPORT_NO_PACKAGE_REGISTRY

[0m
-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
configurePhase completed in 1 minutes 7 seconds
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j16
[1/1376] Building CXX object laf/base/CMakeFiles/laf-base.dir/debug.cpp.o
[2/1376] Building CXX object laf/base/CMakeFiles/laf-base.dir/errno_string.cpp.o
[3/1376] Building CXX object laf/base/CMakeFiles/laf-base.dir/mem_utils.cpp.o
[4/1376] Building CXX object laf/base/CMakeFiles/laf-base.dir/exception.cpp.o
[5/1376] Building CXX object laf/base/CMakeFiles/laf-base.dir/cfile.cpp.o
[6/1376] Building CXX object laf/base/CMakeFiles/laf-base.dir/dll.cpp.o
[7/1376] Building CXX object laf/base/CMakeFiles/laf-base.dir/launcher.cpp.o
[8/1376] Building CXX object laf/base/CMakeFiles/laf-base.dir/memory_dump.cpp.o
[9/1376] Building CXX object laf/base/CMakeFiles/laf-base.dir/chrono.cpp.o
[10/1376] Building CXX object laf/base/CMakeFiles/laf-base.dir/convert_to.cpp.o
[11/1376] Building CXX object laf/base/CMakeFiles/laf-base.dir/file_handle.cpp.o
[12/1376] Building CXX object laf/base/CMakeFiles/laf-base.dir/base64.cpp.o
[13/1376] Building CXX object laf/base/CMakeFiles/laf-base.dir/memory.cpp.o
[14/1376] Building C object laf/base/CMakeFiles/laf-base.dir/sha1_rfc3174.c.o
[15/1376] Building CXX object laf/base/CMakeFiles/laf-base.dir/log.cpp.o
[16/1376] Building CXX object laf/base/CMakeFiles/laf-base.dir/replace_string.cpp.o
[17/1376] Building CXX object laf/base/CMakeFiles/laf-base.dir/file_content.cpp.o
...
[1096/1376] Building CXX object src/app/CMakeFiles/app-lib.dir/commands/cmd_reverse_frames.cpp.o
[1097/1376] Building CXX object src/app/CMakeFiles/app-lib.dir/commands/cmd_save_mask.cpp.o
[1098/1376] Building CXX object src/app/CMakeFiles/app-lib.dir/commands/cmd_run_command.cpp.o
FAILED: [code=1] src/app/CMakeFiles/app-lib.dir/commands/cmd_run_command.cpp.o 
/nix/store/xy32w323i90dlgscl5zbac0dyvgk7lig-clang-wrapper-21.1.8/bin/clang++ -DCLIP_ENABLE_IMAGE=1 -DENABLE_DATA_RECOVERY -DENABLE_NEWS -DENABLE_SAVE -DENABLE_SCRIPTING -DENABLE_WEBP -DENABLE_WEBSOCKET -DFMT_SHARED -DHAVE_CONFIG_H -DHAVE_CONFIG_OVERRIDE_H=1 -DIXWEBSOCKET_USE_ZLIB -DLAF_FREETYPE -DLAF_LINUX -DLAF_SKIA -DLAF_WITH_CLIP -DLAF_WITH_REGION -DLIBARCHIVE_STATIC -DLUA_FLOORN2I=F2Ifloor -DLUA_USE_LINUX=1 -DNDEBUG -DOBSERVABLE_FAST_LIST -DPNG_NO_MMX_CODE -DSK_ALLOW_STATIC_GLOBAL_INITIALIZERS=1 -DSK_BUILD_FOR_UNIX -DSK_ENABLE_SKSL=1 -DSK_GAMMA_APPLY_TO_A8 -DSK_GAMMA_SRGB -DSK_GL=1 -DSK_INTERNAL -DSK_R32_SHIFT=16 -DSK_SCALAR_TO_FLOAT_EXCLUDED -DSK_SHAPER_HARFBUZZ_AVAILABLE -DSK_SUPPORT_GPU=1 -DSK_UNICODE_AVAILABLE -D_FILE_OFFSET_BITS=64 -I/build/source/third_party/tinyxml2 -I/build/source/third_party/TinyEXIF -I/nix/store/7lwzk9b6030k49f0pfgwk8qapd7nmkjh-pixman-0.46.4/include/pixman-1 -I/build/source/third_party/simpleini -I/build/source/src/observable -I/nix/store/6ibjf5myh9iwmgf3kslhagzs341s1k4c-freetype-2.14.3-dev/include/freetype2 -I/nix/store/zsddj67sr11gnq8lm370shjr2nxqdfa5-harfbuzz-13.2.1-dev/include/harfbuzz -I/build/source/build/src/app -I/build/source/third_party/lua -I/build/source/third_party/IXWebSocket -I/build/source/laf -I/build/source/build/laf -I/build/source/src -I/build/source/laf/clip -I/build/source/src/doc/.. -I/nix/store/j7bdwgc4i3mgbdgizasjasix6zgkqx7c-skia-aseprite-m124-08a5439a6b -I/build/source/src/fixmath/.. -I/build/source/third_party/cityhash/src -I/build/source/src/dio/.. -I/build/source/src/observable/. -I/build/source/third_party/json11 -I/build/source/third_party/libarchive/libarchive/. -I/build/source/third_party/libarchive/libarchive -I/build/source/third_party/tinyexpr -I/build/source/third_party/qoi -Wall -Wno-switch -Wimplicit-fallthrough -O3 -DNDEBUG -std=c++17   -Wno-sign-compare -MD -MT src/app/CMakeFiles/app-lib.dir/commands/cmd_run_command.cpp.o -MF src/app/CMakeFiles/app-lib.dir/commands/cmd_run_command.cpp.o.d -o src/app/CMakeFiles/app-lib.dir/commands/cmd_run_command.cpp.o -c /build/source/src/app/commands/cmd_run_command.cpp
/build/source/src/app/commands/cmd_run_command.cpp:414:35: error: no member named 'format' in namespace 'fmt'; did you mean 'Strings::Format'?
  414 |       expressionResult()->setText(fmt::format(" = {}", v));
      |                                   ^~~~~~~~~~~
      |                                   Strings::Format
/build/source/src/app/i18n/strings.h:56:22: note: 'Strings::Format' declared here
   56 |   static std::string Format(const char* id, Args&&... args)
      |                      ^
1 error generated.
[1099/1376] Building CXX object src/app/CMakeFiles/app-lib.dir/commands/cmd_save_palette.cpp.o
[1100/1376] Building CXX object src/app/CMakeFiles/app-lib.dir/commands/cmd_rotate.cpp.o
[1101/1376] Building CXX object src/app/CMakeFiles/app-lib.dir/commands/cmd_scroll_center.cpp.o
[1102/1376] Building CXX object src/app/CMakeFiles/app-lib.dir/commands/cmd_scroll.cpp.o
[1103/1376] Building CXX object src/app/CMakeFiles/app-lib.dir/commands/cmd_set_color_selector.cpp.o
FAILED: [code=1] src/app/CMakeFiles/app-lib.dir/commands/cmd_set_color_selector.cpp.o 
/nix/store/xy32w323i90dlgscl5zbac0dyvgk7lig-clang-wrapper-21.1.8/bin/clang++ -DCLIP_ENABLE_IMAGE=1 -DENABLE_DATA_RECOVERY -DENABLE_NEWS -DENABLE_SAVE -DENABLE_SCRIPTING -DENABLE_WEBP -DENABLE_WEBSOCKET -DFMT_SHARED -DHAVE_CONFIG_H -DHAVE_CONFIG_OVERRIDE_H=1 -DIXWEBSOCKET_USE_ZLIB -DLAF_FREETYPE -DLAF_LINUX -DLAF_SKIA -DLAF_WITH_CLIP -DLAF_WITH_REGION -DLIBARCHIVE_STATIC -DLUA_FLOORN2I=F2Ifloor -DLUA_USE_LINUX=1 -DNDEBUG -DOBSERVABLE_FAST_LIST -DPNG_NO_MMX_CODE -DSK_ALLOW_STATIC_GLOBAL_INITIALIZERS=1 -DSK_BUILD_FOR_UNIX -DSK_ENABLE_SKSL=1 -DSK_GAMMA_APPLY_TO_A8 -DSK_GAMMA_SRGB -DSK_GL=1 -DSK_INTERNAL -DSK_R32_SHIFT=16 -DSK_SCALAR_TO_FLOAT_EXCLUDED -DSK_SHAPER_HARFBUZZ_AVAILABLE -DSK_SUPPORT_GPU=1 -DSK_UNICODE_AVAILABLE -D_FILE_OFFSET_BITS=64 -I/build/source/third_party/tinyxml2 -I/build/source/third_party/TinyEXIF -I/nix/store/7lwzk9b6030k49f0pfgwk8qapd7nmkjh-pixman-0.46.4/include/pixman-1 -I/build/source/third_party/simpleini -I/build/source/src/observable -I/nix/store/6ibjf5myh9iwmgf3kslhagzs341s1k4c-freetype-2.14.3-dev/include/freetype2 -I/nix/store/zsddj67sr11gnq8lm370shjr2nxqdfa5-harfbuzz-13.2.1-dev/include/harfbuzz -I/build/source/build/src/app -I/build/source/third_party/lua -I/build/source/third_party/IXWebSocket -I/build/source/laf -I/build/source/build/laf -I/build/source/src -I/build/source/laf/clip -I/build/source/src/doc/.. -I/nix/store/j7bdwgc4i3mgbdgizasjasix6zgkqx7c-skia-aseprite-m124-08a5439a6b -I/build/source/src/fixmath/.. -I/build/source/third_party/cityhash/src -I/build/source/src/dio/.. -I/build/source/src/observable/. -I/build/source/third_party/json11 -I/build/source/third_party/libarchive/libarchive/. -I/build/source/third_party/libarchive/libarchive -I/build/source/third_party/tinyexpr -I/build/source/third_party/qoi -Wall -Wno-switch -Wimplicit-fallthrough -O3 -DNDEBUG -std=c++17   -Wno-sign-compare -MD -MT src/app/CMakeFiles/app-lib.dir/commands/cmd_set_color_selector.cpp.o -MF src/app/CMakeFiles/app-lib.dir/commands/cmd_set_color_selector.cpp.o.d -o src/app/CMakeFiles/app-lib.dir/commands/cmd_set_color_selector.cpp.o -c /build/source/src/app/commands/cmd_set_color_selector.cpp
/build/source/src/app/commands/cmd_set_color_selector.cpp:99:10: error: no member named 'format' in namespace 'fmt'; did you mean 'Strings::Format'?
   99 |   return fmt::format("{0}: {1}", Command::onGetFriendlyName(), type);
      |          ^~~~~~~~~~~
      |          Strings::Format
/build/source/src/app/i18n/strings.h:56:22: note: 'Strings::Format' declared here
   56 |   static std::string Format(const char* id, Args&&... args)
      |                      ^
1 error generated.
[1104/1376] Building CXX object src/app/CMakeFiles/app-lib.dir/commands/cmd_select_palette.cpp.o
[1105/1376] Building CXX object src/app/CMakeFiles/app-lib.dir/commands/cmd_set_palette.cpp.o
[1106/1376] Building CXX object src/app/CMakeFiles/app-lib.dir/commands/cmd_select_tile.cpp.o
[1107/1376] Building CXX object src/app/CMakeFiles/app-lib.dir/commands/cmd_set_palette_entry_size.cpp.o
[1108/1376] Building CXX object src/app/CMakeFiles/app-lib.dir/commands/cmd_save_file.cpp.o
[1109/1376] Building CXX object src/app/CMakeFiles/app-lib.dir/commands/cmd_set_ink_type.cpp.o
[1110/1376] Building CXX object src/app/CMakeFiles/app-lib.dir/commands/cmd_set_loop_section.cpp.o
[1111/1376] Building CXX object src/app/CMakeFiles/app-lib.dir/commands/cmd_set_same_ink.cpp.o
[1112/1376] Building CXX object src/app/CMakeFiles/app-lib.dir/commands/cmd_show.cpp.o
[1113/1376] Building CXX object src/app/CMakeFiles/app-lib.dir/commands/cmd_options.cpp.o
ninja: build stopped: subcommand failed.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.3, NixOS, 26.11 (Zokor), 26.11.20260813.0e251e2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/31w94yhfpllma9jnlgavjkzsfs548ijx-source`

### Notify maintainers

@iamanaws 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/553150
