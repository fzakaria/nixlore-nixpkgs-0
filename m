From: "ttimasdf" <ttimasdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wpsoffice-cn: WPS Spreadsheet (et) / Presentation (wpp) / PDF (wpspdf) cannot launch
Date: Fri, 07 Nov 2025 09:39:12 +0000
Message-ID: <459415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459415
X-GitHub-Login: ttimasdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

running any application other than WPS writer, causes it to fail to start.

strace log attached below.

### Steps to reproduce

install wpsoffice-cn from nixpkgs.
launch `et` / `wpp` / `wpspdf` from terminal.
nothing happens, process exit code 0.

full strace log attached below.

### Expected behaviour

applications should start normally

### Screenshots

_No response_

### Relevant log output

```console
# strace -f opt/kingsoft/wps-office/office6/et

execve("opt/kingsoft/wps-office/office6/et", ["opt/kingsoft/wps-office/office6/"...], 0x7ffd8c3e3278 /* 99 vars */) = 0
brk(NULL)                               = 0x56498932e000
mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f17b0c7c000
access("/etc/ld-nix.so.preload", R_OK)  = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/d6spmgs7bvam7k32p15yx2wicr7cdf06-cups-2.4.14-lib/lib/glibc-hwcaps/x86-64-v3/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/d6spmgs7bvam7k32p15yx2wicr7cdf06-cups-2.4.14-lib/lib/glibc-hwcaps/x86-64-v3/", 0x7ffc17e13f40, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/d6spmgs7bvam7k32p15yx2wicr7cdf06-cups-2.4.14-lib/lib/glibc-hwcaps/x86-64-v2/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/d6spmgs7bvam7k32p15yx2wicr7cdf06-cups-2.4.14-lib/lib/glibc-hwcaps/x86-64-v2/", 0x7ffc17e13f40, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/d6spmgs7bvam7k32p15yx2wicr7cdf06-cups-2.4.14-lib/lib/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/d6spmgs7bvam7k32p15yx2wicr7cdf06-cups-2.4.14-lib/lib/", {st_mode=S_IFDIR|0555, st_size=0, ...}, 0) = 0
openat(AT_FDCWD, "/nix/store/1c663ln6chbg168dmri24z9nx6i9g65a-dbus-1.14.10-lib/lib/glibc-hwcaps/x86-64-v3/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/1c663ln6chbg168dmri24z9nx6i9g65a-dbus-1.14.10-lib/lib/glibc-hwcaps/x86-64-v3/", 0x7ffc17e13f40, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/1c663ln6chbg168dmri24z9nx6i9g65a-dbus-1.14.10-lib/lib/glibc-hwcaps/x86-64-v2/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/1c663ln6chbg168dmri24z9nx6i9g65a-dbus-1.14.10-lib/lib/glibc-hwcaps/x86-64-v2/", 0x7ffc17e13f40, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/1c663ln6chbg168dmri24z9nx6i9g65a-dbus-1.14.10-lib/lib/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/1c663ln6chbg168dmri24z9nx6i9g65a-dbus-1.14.10-lib/lib/", {st_mode=S_IFDIR|0555, st_size=0, ...}, 0) = 0
openat(AT_FDCWD, "/nix/store/qa1wp9slzzsrx5a0ikw1068bna1zp4kq-pango-1.56.4/lib/glibc-hwcaps/x86-64-v3/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/qa1wp9slzzsrx5a0ikw1068bna1zp4kq-pango-1.56.4/lib/glibc-hwcaps/x86-64-v3/", 0x7ffc17e13f40, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qa1wp9slzzsrx5a0ikw1068bna1zp4kq-pango-1.56.4/lib/glibc-hwcaps/x86-64-v2/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/qa1wp9slzzsrx5a0ikw1068bna1zp4kq-pango-1.56.4/lib/glibc-hwcaps/x86-64-v2/", 0x7ffc17e13f40, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qa1wp9slzzsrx5a0ikw1068bna1zp4kq-pango-1.56.4/lib/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/qa1wp9slzzsrx5a0ikw1068bna1zp4kq-pango-1.56.4/lib/", {st_mode=S_IFDIR|0555, st_size=0, ...}, 0) = 0
openat(AT_FDCWD, "/nix/store/6691kcgga355dnqcn3czar0g3fn2pxcj-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office/office6/glibc-hwcaps/x86-64-v3/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/6691kcgga355dnqcn3czar0g3fn2pxcj-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office/office6/glibc-hwcaps/x86-64-v3/", 0x7ffc17e13f40, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/6691kcgga355dnqcn3czar0g3fn2pxcj-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office/office6/glibc-hwcaps/x86-64-v2/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/6691kcgga355dnqcn3czar0g3fn2pxcj-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office/office6/glibc-hwcaps/x86-64-v2/", 0x7ffc17e13f40, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/6691kcgga355dnqcn3czar0g3fn2pxcj-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office/office6/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/6691kcgga355dnqcn3czar0g3fn2pxcj-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office/office6/", {st_mode=S_IFDIR|0555, st_size=0, ...}, 0) = 0
openat(AT_FDCWD, "/nix/store/z7a34j3xnp66rpddayyxrxwsahxccbip-gcc-14.3.0-lib/lib/glibc-hwcaps/x86-64-v3/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/z7a34j3xnp66rpddayyxrxwsahxccbip-gcc-14.3.0-lib/lib/glibc-hwcaps/x86-64-v3/", 0x7ffc17e13f40, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/z7a34j3xnp66rpddayyxrxwsahxccbip-gcc-14.3.0-lib/lib/glibc-hwcaps/x86-64-v2/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/z7a34j3xnp66rpddayyxrxwsahxccbip-gcc-14.3.0-lib/lib/glibc-hwcaps/x86-64-v2/", 0x7ffc17e13f40, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/z7a34j3xnp66rpddayyxrxwsahxccbip-gcc-14.3.0-lib/lib/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/z7a34j3xnp66rpddayyxrxwsahxccbip-gcc-14.3.0-lib/lib/", {st_mode=S_IFDIR|0555, st_size=0, ...}, 0) = 0
openat(AT_FDCWD, "/nix/store/mnd897flngivhxnw8sxznhrcwwc9vyk3-gcc-14.3.0-libgcc/lib/glibc-hwcaps/x86-64-v3/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/mnd897flngivhxnw8sxznhrcwwc9vyk3-gcc-14.3.0-libgcc/lib/glibc-hwcaps/x86-64-v3/", 0x7ffc17e13f40, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/mnd897flngivhxnw8sxznhrcwwc9vyk3-gcc-14.3.0-libgcc/lib/glibc-hwcaps/x86-64-v2/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/mnd897flngivhxnw8sxznhrcwwc9vyk3-gcc-14.3.0-libgcc/lib/glibc-hwcaps/x86-64-v2/", 0x7ffc17e13f40, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/mnd897flngivhxnw8sxznhrcwwc9vyk3-gcc-14.3.0-libgcc/lib/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/mnd897flngivhxnw8sxznhrcwwc9vyk3-gcc-14.3.0-libgcc/lib/", {st_mode=S_IFDIR|0555, st_size=0, ...}, 0) = 0
openat(AT_FDCWD, "/nix/store/daamdpmaz2vjvna55ccrc30qw3qb8h6d-glibc-2.40-66/etc/ld.so.cache", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/daamdpmaz2vjvna55ccrc30qw3qb8h6d-glibc-2.40-66/lib/glibc-hwcaps/x86-64-v3/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/daamdpmaz2vjvna55ccrc30qw3qb8h6d-glibc-2.40-66/lib/glibc-hwcaps/x86-64-v3/", 0x7ffc17e13f40, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/daamdpmaz2vjvna55ccrc30qw3qb8h6d-glibc-2.40-66/lib/glibc-hwcaps/x86-64-v2/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/daamdpmaz2vjvna55ccrc30qw3qb8h6d-glibc-2.40-66/lib/glibc-hwcaps/x86-64-v2/", 0x7ffc17e13f40, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/daamdpmaz2vjvna55ccrc30qw3qb8h6d-glibc-2.40-66/lib/libdl.so.2", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=15688, ...}) = 0
mmap(NULL, 16400, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f17b0c77000
mmap(0x7f17b0c78000, 4096, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1000) = 0x7f17b0c78000
mmap(0x7f17b0c79000, 4096, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x2000) = 0x7f17b0c79000
mmap(0x7f17b0c7a000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x2000) = 0x7f17b0c7a000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/d6spmgs7bvam7k32p15yx2wicr7cdf06-cups-2.4.14-lib/lib/libpthread.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/1c663ln6chbg168dmri24z9nx6i9g65a-dbus-1.14.10-lib/lib/libpthread.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qa1wp9slzzsrx5a0ikw1068bna1zp4kq-pango-1.56.4/lib/libpthread.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/6691kcgga355dnqcn3czar0g3fn2pxcj-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office/office6/libpthread.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/z7a34j3xnp66rpddayyxrxwsahxccbip-gcc-14.3.0-lib/lib/libpthread.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/mnd897flngivhxnw8sxznhrcwwc9vyk3-gcc-14.3.0-libgcc/lib/libpthread.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/daamdpmaz2vjvna55ccrc30qw3qb8h6d-glibc-2.40-66/lib/libpthread.so.0", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=16536, ...}) = 0
mmap(NULL, 16400, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f17b0c72000
mmap(0x7f17b0c73000, 4096, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1000) = 0x7f17b0c73000
mmap(0x7f17b0c74000, 4096, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x2000) = 0x7f17b0c74000
mmap(0x7f17b0c75000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x2000) = 0x7f17b0c75000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/d6spmgs7bvam7k32p15yx2wicr7cdf06-cups-2.4.14-lib/lib/libtcmalloc_minimal.so.4", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/1c663ln6chbg168dmri24z9nx6i9g65a-dbus-1.14.10-lib/lib/libtcmalloc_minimal.so.4", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qa1wp9slzzsrx5a0ikw1068bna1zp4kq-pango-1.56.4/lib/libtcmalloc_minimal.so.4", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/6691kcgga355dnqcn3czar0g3fn2pxcj-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office/office6/libtcmalloc_minimal.so.4", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0000\321\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=201536, ...}) = 0
mmap(NULL, 6173504, PROT_NONE, MAP_PRIVATE|MAP_ANONYMOUS|MAP_DENYWRITE, -1, 0) = 0x7f17b068e000
mmap(0x7f17b0800000, 4076352, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0) = 0x7f17b0800000
munmap(0x7f17b068e000, 1515520)         = 0
munmap(0x7f17b0be4000, 578368)          = 0
mprotect(0x7f17b0828000, 3887104, PROT_NONE) = 0
mmap(0x7f17b0a28000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x28000) = 0x7f17b0a28000
mmap(0x7f17b0a2a000, 1777944, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7f17b0a2a000
mmap(0x7f17b0bdd000, 28672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x2b000) = 0x7f17b0bdd000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/d6spmgs7bvam7k32p15yx2wicr7cdf06-cups-2.4.14-lib/lib/liblibsafec.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/1c663ln6chbg168dmri24z9nx6i9g65a-dbus-1.14.10-lib/lib/liblibsafec.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qa1wp9slzzsrx5a0ikw1068bna1zp4kq-pango-1.56.4/lib/liblibsafec.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/6691kcgga355dnqcn3czar0g3fn2pxcj-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office/office6/liblibsafec.so", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0444, st_size=107248, ...}) = 0
mmap(NULL, 119536, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f17b0c54000
mmap(0x7f17b0c5b000, 69632, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x6000) = 0x7f17b0c5b000
mmap(0x7f17b0c6c000, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x16000) = 0x7f17b0c6c000
mmap(0x7f17b0c6d000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x16000) = 0x7f17b0c6d000
mmap(0x7f17b0c6f000, 12288, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x18000) = 0x7f17b0c6f000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/d6spmgs7bvam7k32p15yx2wicr7cdf06-cups-2.4.14-lib/lib/libstdc++.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/1c663ln6chbg168dmri24z9nx6i9g65a-dbus-1.14.10-lib/lib/libstdc++.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qa1wp9slzzsrx5a0ikw1068bna1zp4kq-pango-1.56.4/lib/libstdc++.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/6691kcgga355dnqcn3czar0g3fn2pxcj-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office/office6/libstdc++.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/z7a34j3xnp66rpddayyxrxwsahxccbip-gcc-14.3.0-lib/lib/libstdc++.so.6", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\3\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=3164136, ...}) = 0
mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f17b0c52000
mmap(NULL, 2560064, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f17b0400000
mmap(0x7f17b04a5000, 1232896, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xa5000) = 0x7f17b04a5000
mmap(0x7f17b05d2000, 581632, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1d2000) = 0x7f17b05d2000
mmap(0x7f17b0660000, 57344, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x25f000) = 0x7f17b0660000
mmap(0x7f17b066e000, 12352, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7f17b066e000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/d6spmgs7bvam7k32p15yx2wicr7cdf06-cups-2.4.14-lib/lib/libm.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/1c663ln6chbg168dmri24z9nx6i9g65a-dbus-1.14.10-lib/lib/libm.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qa1wp9slzzsrx5a0ikw1068bna1zp4kq-pango-1.56.4/lib/libm.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/6691kcgga355dnqcn3czar0g3fn2pxcj-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office/office6/libm.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/z7a34j3xnp66rpddayyxrxwsahxccbip-gcc-14.3.0-lib/lib/libm.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/mnd897flngivhxnw8sxznhrcwwc9vyk3-gcc-14.3.0-libgcc/lib/libm.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/daamdpmaz2vjvna55ccrc30qw3qb8h6d-glibc-2.40-66/lib/libm.so.6", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\3\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=1029504, ...}) = 0
mmap(NULL, 946200, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f17b0718000
mmap(0x7f17b0728000, 507904, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x10000) = 0x7f17b0728000
mmap(0x7f17b07a4000, 368640, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x8c000) = 0x7f17b07a4000
mmap(0x7f17b07fe000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xe5000) = 0x7f17b07fe000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/d6spmgs7bvam7k32p15yx2wicr7cdf06-cups-2.4.14-lib/lib/libgcc_s.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/1c663ln6chbg168dmri24z9nx6i9g65a-dbus-1.14.10-lib/lib/libgcc_s.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qa1wp9slzzsrx5a0ikw1068bna1zp4kq-pango-1.56.4/lib/libgcc_s.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/6691kcgga355dnqcn3czar0g3fn2pxcj-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office/office6/libgcc_s.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/z7a34j3xnp66rpddayyxrxwsahxccbip-gcc-14.3.0-lib/lib/libgcc_s.so.1", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0444, st_size=201064, ...}) = 0
mmap(NULL, 184808, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f17b0c24000
mmap(0x7f17b0c28000, 147456, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x4000) = 0x7f17b0c28000
mmap(0x7f17b0c4c000, 16384, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x28000) = 0x7f17b0c4c000
mmap(0x7f17b0c50000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x2c000) = 0x7f17b0c50000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/d6spmgs7bvam7k32p15yx2wicr7cdf06-cups-2.4.14-lib/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/1c663ln6chbg168dmri24z9nx6i9g65a-dbus-1.14.10-lib/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qa1wp9slzzsrx5a0ikw1068bna1zp4kq-pango-1.56.4/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/6691kcgga355dnqcn3czar0g3fn2pxcj-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office/office6/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/z7a34j3xnp66rpddayyxrxwsahxccbip-gcc-14.3.0-lib/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/mnd897flngivhxnw8sxznhrcwwc9vyk3-gcc-14.3.0-libgcc/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/daamdpmaz2vjvna55ccrc30qw3qb8h6d-glibc-2.40-66/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\3\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\260\246\2\0\0\0\0\0"..., 832) = 832
pread64(3, "\6\0\0\0\4\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0"..., 840, 64) = 840
fstat(3, {st_mode=S_IFREG|0555, st_size=2400760, ...}) = 0
pread64(3, "\6\0\0\0\4\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0"..., 840, 64) = 840
mmap(NULL, 2133464, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f17b0000000
mmap(0x7f17b0028000, 1568768, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x28000) = 0x7f17b0028000
mmap(0x7f17b01a7000, 323584, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1a7000) = 0x7f17b01a7000
mmap(0x7f17b01f6000, 24576, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1f5000) = 0x7f17b01f6000
mmap(0x7f17b01fc000, 52696, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7f17b01fc000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/z7a34j3xnp66rpddayyxrxwsahxccbip-gcc-14.3.0-lib/lib/librt.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/mnd897flngivhxnw8sxznhrcwwc9vyk3-gcc-14.3.0-libgcc/lib/librt.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/daamdpmaz2vjvna55ccrc30qw3qb8h6d-glibc-2.40-66/lib/librt.so.1", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=16352, ...}) = 0
mmap(NULL, 16400, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f17b0c1f000
mmap(0x7f17b0c20000, 4096, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1000) = 0x7f17b0c20000
mmap(0x7f17b0c21000, 4096, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x2000) = 0x7f17b0c21000
mmap(0x7f17b0c22000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x2000) = 0x7f17b0c22000
close(3)                                = 0
mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f17b0c1d000
mmap(NULL, 12288, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f17b0c1a000
arch_prctl(ARCH_SET_FS, 0x7f17b0c1a780) = 0
set_tid_address(0x7f17b0c1aa50)         = 52064
set_robust_list(0x7f17b0c1aa60, 24)     = 0
rseq(0x7f17b0c1b0a0, 0x20, 0, 0x53053053) = 0
mprotect(0x7f17b01f6000, 16384, PROT_READ) = 0
mprotect(0x7f17b0c22000, 4096, PROT_READ) = 0
mprotect(0x7f17b0c50000, 4096, PROT_READ) = 0
mprotect(0x7f17b07fe000, 4096, PROT_READ) = 0
mprotect(0x7f17b0660000, 53248, PROT_READ) = 0
mprotect(0x7f17b0c75000, 4096, PROT_READ) = 0
mprotect(0x7f17b0c6c000, 4096, PROT_READ) = 0
mprotect(0x7f17b0c7a000, 4096, PROT_READ) = 0
mprotect(0x7f17b0a28000, 4096, PROT_READ) = 0
mprotect(0x56495c3e0000, 176128, PROT_READ) = 0
mprotect(0x7f17b0cbb000, 8192, PROT_READ) = 0
prlimit64(0, RLIMIT_STACK, NULL, {rlim_cur=8192*1024, rlim_max=RLIM64_INFINITY}) = 0
futex(0x7f17b066e6bc, FUTEX_WAKE_PRIVATE, 2147483647) = 0
brk(NULL)                               = 0x56498932e000
futex(0x7f17b0bd8010, FUTEX_WAKE_PRIVATE, 2147483647) = 0
brk(0x564989b2e000)                     = 0x564989b2e000
brk(0x564989c2e000)                     = 0x564989c2e000
openat(AT_FDCWD, "/sys/devices/system/cpu/online", O_RDONLY|O_CLOEXEC) = 3
read(3, "0-31\n", 1024)                 = 5
close(3)                                = 0
futex(0x7ffc17e14de4, FUTEX_WAKE, 1)    = 0
futex(0x7ffc17e14de4, FUTEX_WAKE_PRIVATE, 1) = 0
rt_sigaction(SIGILL, {sa_handler=0x56495c35f5f0, sa_mask=[ILL], sa_flags=SA_RESTORER|SA_RESTART, sa_restorer=0x7f17b00419c0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=0}, 8) = 0
rt_sigprocmask(SIG_BLOCK, NULL, [], 8)  = 0
rt_sigprocmask(SIG_SETMASK, [], NULL, 8) = 0
rt_sigaction(SIGILL, {sa_handler=SIG_DFL, sa_mask=[ILL], sa_flags=SA_RESTORER|SA_RESTART, sa_restorer=0x7f17b00419c0}, {sa_handler=0x56495c35f5f0, sa_mask=[ILL], sa_flags=SA_RESTORER|SA_RESTART, sa_restorer=0x7f17b00419c0}, 8) = 0
rt_sigaction(SIGILL, {sa_handler=0x56495c35f5f0, sa_mask=[ILL], sa_flags=SA_RESTORER|SA_RESTART, sa_restorer=0x7f17b00419c0}, {sa_handler=SIG_DFL, sa_mask=[ILL], sa_flags=SA_RESTORER|SA_RESTART, sa_restorer=0x7f17b00419c0}, 8) = 0
rt_sigprocmask(SIG_BLOCK, NULL, [], 8)  = 0
rt_sigprocmask(SIG_SETMASK, [], NULL, 8) = 0
rt_sigaction(SIGILL, {sa_handler=SIG_DFL, sa_mask=[ILL], sa_flags=SA_RESTORER|SA_RESTART, sa_restorer=0x7f17b00419c0}, {sa_handler=0x56495c35f5f0, sa_mask=[ILL], sa_flags=SA_RESTORER|SA_RESTART, sa_restorer=0x7f17b00419c0}, 8) = 0
rt_sigaction(SIGILL, {sa_handler=0x56495c35f5f0, sa_mask=[ILL], sa_flags=SA_RESTORER|SA_RESTART, sa_restorer=0x7f17b00419c0}, {sa_handler=SIG_DFL, sa_mask=[ILL], sa_flags=SA_RESTORER|SA_RESTART, sa_restorer=0x7f17b00419c0}, 8) = 0
rt_sigprocmask(SIG_BLOCK, NULL, [], 8)  = 0
rt_sigprocmask(SIG_SETMASK, [], NULL, 8) = 0
rt_sigaction(SIGILL, {sa_handler=SIG_DFL, sa_mask=[ILL], sa_flags=SA_RESTORER|SA_RESTART, sa_restorer=0x7f17b00419c0}, {sa_handler=0x56495c35f5f0, sa_mask=[ILL], sa_flags=SA_RESTORER|SA_RESTART, sa_restorer=0x7f17b00419c0}, 8) = 0
getpid()                                = 52064
stat("/proc/52064/exe", {st_mode=S_IFREG|0555, st_size=3429208, ...}) = 0
lstat("/proc/52064/exe", {st_mode=S_IFLNK|0777, st_size=0, ...}) = 0
readlink("/proc", 0x7ffc17e147c0, 1023) = -1 EINVAL (Invalid argument)
readlink("/proc/52064", 0x7ffc17e147c0, 1023) = -1 EINVAL (Invalid argument)
readlink("/proc/52064/exe", "/nix/store/6691kcgga355dnqcn3cza"..., 1023) = 104
readlink("/nix", 0x7ffc17e147c0, 1023)  = -1 EINVAL (Invalid argument)
readlink("/nix/store", 0x7ffc17e147c0, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/6691kcgga355dnqcn3czar0g3fn2pxcj-wpsoffice-cn-12.1.2.22571", 0x7ffc17e147c0, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/6691kcgga355dnqcn3czar0g3fn2pxcj-wpsoffice-cn-12.1.2.22571/opt", 0x7ffc17e147c0, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/6691kcgga355dnqcn3czar0g3fn2pxcj-wpsoffice-cn-12.1.2.22571/opt/kingsoft", 0x7ffc17e147c0, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/6691kcgga355dnqcn3czar0g3fn2pxcj-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office", 0x7ffc17e147c0, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/6691kcgga355dnqcn3czar0g3fn2pxcj-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office/office6", 0x7ffc17e147c0, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/6691kcgga355dnqcn3czar0g3fn2pxcj-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office/office6/et", 0x7ffc17e147c0, 1023) = -1 EINVAL (Invalid argument)
stat("/nix/store/6691kcgga355dnqcn3czar0g3fn2pxcj-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office/office6/libkso.so", {st_mode=S_IFREG|0555, st_size=60899976, ...}) = 0
openat(AT_FDCWD, "/sys/devices/system/cpu/online", O_RDONLY|O_CLOEXEC) = 3
read(3, "0-31\n", 1024)                 = 5
close(3)                                = 0
access("/sys/devices/system/cpu/cpu0/cache/index0/shared_cpu_map", R_OK) = 0
access("/sys/devices/system/cpu/cpu0/cache/index1/shared_cpu_map", R_OK) = 0
access("/sys/devices/system/cpu/cpu0/cache/index2/shared_cpu_map", R_OK) = 0
access("/sys/devices/system/cpu/cpu0/cache/index3/shared_cpu_map", R_OK) = 0
access("/sys/devices/system/cpu/cpu0/cache/index4/shared_cpu_map", R_OK) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/sys/devices/system/cpu/cpu0/cache/index3/shared_cpu_map", O_RDONLY) = 3
fstat(3, {st_mode=S_IFREG|0444, st_size=4096, ...}) = 0
read(3, "ffffffff\n", 4096)             = 9
close(3)                                = 0
getpid()                                = 52064
sched_setaffinity(52064, 128, [0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31]) = 0
openat(AT_FDCWD, "/nix/store/7l6arlis4halhgnkw2mp5v4rsf2z3f1g-glibc-locales-2.40-66/lib/locale/locale-archive", O_RDONLY|O_CLOEXEC) = 3
fstat(3, {st_mode=S_IFREG|0444, st_size=3061520, ...}) = 0
mmap(NULL, 3061520, PROT_READ, MAP_PRIVATE, 3, 0) = 0x7f17afc00000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/daamdpmaz2vjvna55ccrc30qw3qb8h6d-glibc-2.40-66/lib/gconv/gconv-modules.cache", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/daamdpmaz2vjvna55ccrc30qw3qb8h6d-glibc-2.40-66/lib/gconv/gconv-modules", O_RDONLY|O_CLOEXEC) = 3
fstat(3, {st_mode=S_IFREG|0444, st_size=3916, ...}) = 0
read(3, "# GNU libc iconv configuration.\n"..., 4096) = 3916
read(3, "", 4096)                       = 0
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/daamdpmaz2vjvna55ccrc30qw3qb8h6d-glibc-2.40-66/lib/gconv/gconv-modules.d", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 3
fstat(3, {st_mode=S_IFDIR|0555, st_size=0, ...}) = 0
getdents64(3, 0x564989b6c030 /* 3 entries */, 32768) = 96
openat(AT_FDCWD, "/nix/store/daamdpmaz2vjvna55ccrc30qw3qb8h6d-glibc-2.40-66/lib/gconv/gconv-modules.d/gconv-modules-extra.conf", O_RDONLY|O_CLOEXEC) = 4
fstat(4, {st_mode=S_IFREG|0444, st_size=53974, ...}) = 0
read(4, "# GNU libc iconv configuration.\n"..., 4096) = 4096
read(4, "B1002//\tJUS_I.B1.002//\nmodule\tJU"..., 4096) = 4096
read(4, "59-5//\nalias\tISO_8859-5//\t\tISO-8"..., 4096) = 4096
read(4, "59-16//\t\tINTERNAL\t\tISO8859-16\t1\n"..., 4096) = 4096
read(4, "-SE-A\t1\nmodule\tINTERNAL\t\tEBCDIC-"..., 4096) = 4096
read(4, "97\t\t1\n\n#\tfrom\t\t\tto\t\t\tmodule\t\tcos"..., 4096) = 4096
read(4, "1\n\n#\tfrom\t\t\tto\t\t\tmodule\t\tcost\nal"..., 4096) = 4096
read(4, "6//\t\tIBM1046//\nalias\tCP1046//\t\tI"..., 4096) = 4096
read(4, "\tto\t\t\tmodule\t\tcost\nalias\tRUSCII/"..., 4096) = 4096
read(4, "03//\nmodule\tCSN_369103//\t\tINTERN"..., 4096) = 4096
read(4, "\tmodule\t\tcost\nalias\tISO-IR-8-1//"..., 4096) = 4096
read(4, "IBM1156\t\t1\n\n#\tfrom\t\t\tto\t\t\tmodule"..., 4096) = 4096
read(4, "\t\tIBM1166//\nalias\tCP1166//\t\tIBM1"..., 4096) = 4096
read(4, "alias\tROMAN9//\t\tHP-ROMAN9//\nalia"..., 4096) = 726
read(4, "", 4096)                       = 0
close(4)                                = 0
getdents64(3, 0x564989b6c030 /* 0 entries */, 32768) = 0
close(3)                                = 0
futex(0x7f17b01fb72c, FUTEX_WAKE_PRIVATE, 2147483647) = 0
stat("/nix/store/6691kcgga355dnqcn3czar0g3fn2pxcj-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office/office6/libkso.so", {st_mode=S_IFREG|0555, st_size=60899976, ...}) = 0
openat(AT_FDCWD, "/nix/store/6691kcgga355dnqcn3czar0g3fn2pxcj-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office/office6/libkbaseconfigcenter.so", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=401744, ...}) = 0
mmap(NULL, 414032, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f17b06b2000
mmap(0x7f17b06d6000, 196608, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x23000) = 0x7f17b06d6000
mmap(0x7f17b0706000, 12288, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x52000) = 0x7f17b0706000
mmap(0x7f17b0709000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x54000) = 0x7f17b0709000
mmap(0x7f17b070b000, 53248, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x56000) = 0x7f17b070b000
close(3)                                = 0
mprotect(0x7f17b0706000, 12288, PROT_READ) = 0
openat(AT_FDCWD, "/home/u/.config/Kingsoft/Office.conf", O_RDONLY|O_CLOEXEC) = 3
fcntl(3, F_SETFD, FD_CLOEXEC)           = 0
fstat(3, {st_mode=S_IFREG|0644, st_size=5084, ...}) = 0
fstatfs(3, {f_type=BCACHEFS_SUPER_MAGIC, f_bsize=4096, f_blocks=113312460, f_bfree=72303743, f_bavail=71191377, f_files=1159036152, f_ffree=1156859892, f_fsid={val=[0xc0cf210e, 0x2dc7c94f]}, f_namelen=512, f_frsize=4096, f_flags=ST_VALID|ST_RELATIME}) = 0
fcntl(3, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
read(3, "[6.0]\ncommon\\PromeWindowCount=2\n"..., 5084) = 5084
close(3)                                = 0
getpid()                                = 52064
stat("/proc/52064/exe", {st_mode=S_IFREG|0555, st_size=3429208, ...}) = 0
lstat("/proc/52064/exe", {st_mode=S_IFLNK|0777, st_size=0, ...}) = 0
readlink("/proc", 0x7ffc17e14170, 1023) = -1 EINVAL (Invalid argument)
readlink("/proc/52064", 0x7ffc17e14170, 1023) = -1 EINVAL (Invalid argument)
readlink("/proc/52064/exe", "/nix/store/6691kcgga355dnqcn3cza"..., 1023) = 104
readlink("/nix", 0x7ffc17e14170, 1023)  = -1 EINVAL (Invalid argument)
readlink("/nix/store", 0x7ffc17e14170, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/6691kcgga355dnqcn3czar0g3fn2pxcj-wpsoffice-cn-12.1.2.22571", 0x7ffc17e14170, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/6691kcgga355dnqcn3czar0g3fn2pxcj-wpsoffice-cn-12.1.2.22571/opt", 0x7ffc17e14170, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/6691kcgga355dnqcn3czar0g3fn2pxcj-wpsoffice-cn-12.1.2.22571/opt/kingsoft", 0x7ffc17e14170, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/6691kcgga355dnqcn3czar0g3fn2pxcj-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office", 0x7ffc17e14170, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/6691kcgga355dnqcn3czar0g3fn2pxcj-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office/office6", 0x7ffc17e14170, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/6691kcgga355dnqcn3czar0g3fn2pxcj-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office/office6/et", 0x7ffc17e14170, 1023) = -1 EINVAL (Invalid argument)
stat("/nix/store/6691kcgga355dnqcn3czar0g3fn2pxcj-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office/office6/libkso.so", {st_mode=S_IFREG|0555, st_size=60899976, ...}) = 0
openat(AT_FDCWD, "/nix/store/6691kcgga355dnqcn3czar0g3fn2pxcj-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office/office6/cfgs/oem.ini", O_RDONLY|O_CLOEXEC) = 3
fcntl(3, F_SETFD, FD_CLOEXEC)           = 0
fstat(3, {st_mode=S_IFREG|0444, st_size=3421, ...}) = 0
fstatfs(3, {f_type=BCACHEFS_SUPER_MAGIC, f_bsize=4096, f_blocks=113312460, f_bfree=72303743, f_bavail=71191377, f_files=1159036152, f_ffree=1156859892, f_fsid={val=[0xc0cf210e, 0x2dc7c94f]}, f_namelen=512, f_frsize=4096, f_flags=ST_VALID|ST_RDONLY|ST_NOSUID|ST_NODEV|ST_RELATIME}) = 0
fcntl(3, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
read(3, "[useranalysis]\nqcQVSSyiT2ir6bvb7"..., 3421) = 3421
close(3)                                = 0
stat("/nix/store/6691kcgga355dnqcn3czar0g3fn2pxcj-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office/office6/libkso.so", {st_mode=S_IFREG|0555, st_size=60899976, ...}) = 0
futex(0x7f17b070a550, FUTEX_WAKE_PRIVATE, 2147483647) = 0
openat(AT_FDCWD, "/nix/store/6691kcgga355dnqcn3czar0g3fn2pxcj-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office/office6/cfgs/product_new.dat", O_RDONLY|O_CLOEXEC) = 3
fcntl(3, F_SETFD, FD_CLOEXEC)           = 0
fstat(3, {st_mode=S_IFREG|0444, st_size=600262, ...}) = 0
fstatfs(3, {f_type=BCACHEFS_SUPER_MAGIC, f_bsize=4096, f_blocks=113312460, f_bfree=72303743, f_bavail=71191377, f_files=1159036152, f_ffree=1156859892, f_fsid={val=[0xc0cf210e, 0x2dc7c94f]}, f_namelen=512, f_frsize=4096, f_flags=ST_VALID|ST_RDONLY|ST_NOSUID|ST_NODEV|ST_RELATIME}) = 0
fcntl(3, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
brk(0x564989d2e000)                     = 0x564989d2e000
read(3, "[default]\n--xUMxdVaGUfZnNWWVP0SU"..., 600262) = 600262
close(3)                                = 0
brk(0x564989e2e000)                     = 0x564989e2e000
stat("/nix/store/6691kcgga355dnqcn3czar0g3fn2pxcj-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office/office6/libkso.so", {st_mode=S_IFREG|0555, st_size=60899976, ...}) = 0
futex(0x7f17b070a5b8, FUTEX_WAKE_PRIVATE, 2147483647) = 0
stat("/nix/store/6691kcgga355dnqcn3czar0g3fn2pxcj-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office/office6/libkso.so", {st_mode=S_IFREG|0555, st_size=60899976, ...}) = 0
openat(AT_FDCWD, "/nix/store/6691kcgga355dnqcn3czar0g3fn2pxcj-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office/office6/cfgs/setup.cfg", O_RDONLY|O_CLOEXEC) = 3
fcntl(3, F_SETFD, FD_CLOEXEC)           = 0
fstat(3, {st_mode=S_IFREG|0444, st_size=388, ...}) = 0
fstatfs(3, {f_type=BCACHEFS_SUPER_MAGIC, f_bsize=4096, f_blocks=113312460, f_bfree=72303743, f_bavail=71191377, f_files=1159036152, f_ffree=1156859892, f_fsid={val=[0xc0cf210e, 0x2dc7c94f]}, f_namelen=512, f_frsize=4096, f_flags=ST_VALID|ST_RDONLY|ST_NOSUID|ST_NODEV|ST_RELATIME}) = 0
fcntl(3, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
read(3, "[Version]\nMajorVersion=12\nFirstV"..., 388) = 388
close(3)                                = 0
openat(AT_FDCWD, "/home/u/.config/Kingsoft/Office6.conf", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/home/u/.config/Kingsoft/Office.conf", O_RDONLY|O_CLOEXEC) = 3
fcntl(3, F_SETFD, FD_CLOEXEC)           = 0
fstat(3, {st_mode=S_IFREG|0644, st_size=5084, ...}) = 0
fstatfs(3, {f_type=BCACHEFS_SUPER_MAGIC, f_bsize=4096, f_blocks=113312460, f_bfree=72303743, f_bavail=71191377, f_files=1159036152, f_ffree=1156859892, f_fsid={val=[0xc0cf210e, 0x2dc7c94f]}, f_namelen=512, f_frsize=4096, f_flags=ST_VALID|ST_RELATIME}) = 0
fcntl(3, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
read(3, "[6.0]\ncommon\\PromeWindowCount=2\n"..., 5084) = 5084
close(3)                                = 0
stat("/nix/store/6691kcgga355dnqcn3czar0g3fn2pxcj-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office/office6/libkso.so", {st_mode=S_IFREG|0555, st_size=60899976, ...}) = 0
openat(AT_FDCWD, "/nix/store/6691kcgga355dnqcn3czar0g3fn2pxcj-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office/office6/cfgs/setup.cfg", O_RDONLY|O_CLOEXEC) = 3
fcntl(3, F_SETFD, FD_CLOEXEC)           = 0
fstat(3, {st_mode=S_IFREG|0444, st_size=388, ...}) = 0
fstatfs(3, {f_type=BCACHEFS_SUPER_MAGIC, f_bsize=4096, f_blocks=113312460, f_bfree=72303743, f_bavail=71191377, f_files=1159036152, f_ffree=1156859892, f_fsid={val=[0xc0cf210e, 0x2dc7c94f]}, f_namelen=512, f_frsize=4096, f_flags=ST_VALID|ST_RDONLY|ST_NOSUID|ST_NODEV|ST_RELATIME}) = 0
fcntl(3, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
read(3, "[Version]\nMajorVersion=12\nFirstV"..., 388) = 388
close(3)                                = 0
stat("/nix/store/6691kcgga355dnqcn3czar0g3fn2pxcj-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office/office6/libkso.so", {st_mode=S_IFREG|0555, st_size=60899976, ...}) = 0
openat(AT_FDCWD, "/nix/store/6691kcgga355dnqcn3czar0g3fn2pxcj-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office/office6/mui", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 3
fstat(3, {st_mode=S_IFDIR|0555, st_size=0, ...}) = 0
getdents64(3, 0x564989c62030 /* 8 entries */, 32768) = 240
stat("/nix/store/6691kcgga355dnqcn3czar0g3fn2pxcj-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office/office6/mui/ru_RU/lang.conf", {st_mode=S_IFREG|0444, st_size=163, ...}) = 0
openat(AT_FDCWD, "/nix/store/6691kcgga355dnqcn3czar0g3fn2pxcj-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office/office6/mui/ru_RU/lang.conf", O_RDONLY|O_CLOEXEC) = 4
fcntl(4, F_SETFD, FD_CLOEXEC)           = 0
fstat(4, {st_mode=S_IFREG|0444, st_size=163, ...}) = 0
fstatfs(4, {f_type=BCACHEFS_SUPER_MAGIC, f_bsize=4096, f_blocks=113312460, f_bfree=72303743, f_bavail=71191377, f_files=1159036152, f_ffree=1156859892, f_fsid={val=[0xc0cf210e, 0x2dc7c94f]}, f_namelen=512, f_frsize=4096, f_flags=ST_VALID|ST_RDONLY|ST_NOSUID|ST_NODEV|ST_RELATIME}) = 0
fcntl(4, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
read(4, "[Language]\r\nDisplayName=\320\240\321\203\321\201\321\201"..., 163) = 163
close(4)                                = 0
stat("/nix/store/6691kcgga355dnqcn3czar0g3fn2pxcj-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office/office6/mui/ug_CN/lang.conf", {st_mode=S_IFREG|0444, st_size=173, ...}) = 0
openat(AT_FDCWD, "/nix/store/6691kcgga355dnqcn3czar0g3fn2pxcj-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office/office6/mui/ug_CN/lang.conf", O_RDONLY|O_CLOEXEC) = 4
fcntl(4, F_SETFD, FD_CLOEXEC)           = 0
fstat(4, {st_mode=S_IFREG|0444, st_size=173, ...}) = 0
fstatfs(4, {f_type=BCACHEFS_SUPER_MAGIC, f_bsize=4096, f_blocks=113312460, f_bfree=72303743, f_bavail=71191377, f_files=1159036152, f_ffree=1156859892, f_fsid={val=[0xc0cf210e, 0x2dc7c94f]}, f_namelen=512, f_frsize=4096, f_flags=ST_VALID|ST_RDONLY|ST_NOSUID|ST_NODEV|ST_RELATIME}) = 0
fcntl(4, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
read(4, "[Language]\r\nDisplayName=\347\256\200\344\275\223\344\270"..., 173) = 173
close(4)                                = 0
stat("/nix/store/6691kcgga355dnqcn3czar0g3fn2pxcj-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office/office6/mui/zh_CN/lang.conf", {st_mode=S_IFREG|0444, st_size=123, ...}) = 0
openat(AT_FDCWD, "/nix/store/6691kcgga355dnqcn3czar0g3fn2pxcj-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office/office6/mui/zh_CN/lang.conf", O_RDONLY|O_CLOEXEC) = 4
fcntl(4, F_SETFD, FD_CLOEXEC)           = 0
fstat(4, {st_mode=S_IFREG|0444, st_size=123, ...}) = 0
fstatfs(4, {f_type=BCACHEFS_SUPER_MAGIC, f_bsize=4096, f_blocks=113312460, f_bfree=72303743, f_bavail=71191377, f_files=1159036152, f_ffree=1156859892, f_fsid={val=[0xc0cf210e, 0x2dc7c94f]}, f_namelen=512, f_frsize=4096, f_flags=ST_VALID|ST_RDONLY|ST_NOSUID|ST_NODEV|ST_RELATIME}) = 0
fcntl(4, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
read(4, "[Language]\r\nDisplayName=\347\256\200\344\275\223\344\270"..., 123) = 123
close(4)                                = 0
stat("/nix/store/6691kcgga355dnqcn3czar0g3fn2pxcj-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office/office6/mui/en_US/lang.conf", {st_mode=S_IFREG|0444, st_size=122, ...}) = 0
openat(AT_FDCWD, "/nix/store/6691kcgga355dnqcn3czar0g3fn2pxcj-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office/office6/mui/en_US/lang.conf", O_RDONLY|O_CLOEXEC) = 4
fcntl(4, F_SETFD, FD_CLOEXEC)           = 0
fstat(4, {st_mode=S_IFREG|0444, st_size=122, ...}) = 0
fstatfs(4, {f_type=BCACHEFS_SUPER_MAGIC, f_bsize=4096, f_blocks=113312460, f_bfree=72303743, f_bavail=71191377, f_files=1159036152, f_ffree=1156859892, f_fsid={val=[0xc0cf210e, 0x2dc7c94f]}, f_namelen=512, f_frsize=4096, f_flags=ST_VALID|ST_RDONLY|ST_NOSUID|ST_NODEV|ST_RELATIME}) = 0
fcntl(4, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
read(4, "[Language]\r\nDisplayName=English "..., 122) = 122
close(4)                                = 0
stat("/nix/store/6691kcgga355dnqcn3czar0g3fn2pxcj-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office/office6/mui/mn_CN/lang.conf", {st_mode=S_IFREG|0444, st_size=181, ...}) = 0
openat(AT_FDCWD, "/nix/store/6691kcgga355dnqcn3czar0g3fn2pxcj-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office/office6/mui/mn_CN/lang.conf", O_RDONLY|O_CLOEXEC) = 4
fcntl(4, F_SETFD, FD_CLOEXEC)           = 0
fstat(4, {st_mode=S_IFREG|0444, st_size=181, ...}) = 0
fstatfs(4, {f_type=BCACHEFS_SUPER_MAGIC, f_bsize=4096, f_blocks=113312460, f_bfree=72303743, f_bavail=71191377, f_files=1159036152, f_ffree=1156859892, f_fsid={val=[0xc0cf210e, 0x2dc7c94f]}, f_namelen=512, f_frsize=4096, f_flags=ST_VALID|ST_RDONLY|ST_NOSUID|ST_NODEV|ST_RELATIME}) = 0
fcntl(4, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
read(4, "\357\273\277[Language]\r\nDisplayName=\350\222\231\345\217"..., 181) = 181
close(4)                                = 0
stat("/nix/store/6691kcgga355dnqcn3czar0g3fn2pxcj-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office/office6/mui/default/lang.conf", 0x7ffc17e14678) = -1 ENOENT (No such file or directory)
getdents64(3, 0x564989c62030 /* 0 entries */, 32768) = 0
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/6691kcgga355dnqcn3czar0g3fn2pxcj-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office/office6/mui/zh_CN/lang.conf", O_RDONLY|O_CLOEXEC) = 3
fcntl(3, F_SETFD, FD_CLOEXEC)           = 0
fstat(3, {st_mode=S_IFREG|0444, st_size=123, ...}) = 0
fstatfs(3, {f_type=BCACHEFS_SUPER_MAGIC, f_bsize=4096, f_blocks=113312460, f_bfree=72303743, f_bavail=71191377, f_files=1159036152, f_ffree=1156859892, f_fsid={val=[0xc0cf210e, 0x2dc7c94f]}, f_namelen=512, f_frsize=4096, f_flags=ST_VALID|ST_RDONLY|ST_NOSUID|ST_NODEV|ST_RELATIME}) = 0
fcntl(3, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
read(3, "[Language]\r\nDisplayName=\347\256\200\344\275\223\344\270"..., 123) = 123
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/6691kcgga355dnqcn3czar0g3fn2pxcj-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office/office6/mui/zh/lang.conf", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/6691kcgga355dnqcn3czar0g3fn2pxcj-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office/office6/cfgs/oem.ini", O_RDONLY|O_CLOEXEC) = 3
fcntl(3, F_SETFD, FD_CLOEXEC)           = 0
fstat(3, {st_mode=S_IFREG|0444, st_size=3421, ...}) = 0
fstatfs(3, {f_type=BCACHEFS_SUPER_MAGIC, f_bsize=4096, f_blocks=113312460, f_bfree=72303743, f_bavail=71191377, f_files=1159036152, f_ffree=1156859892, f_fsid={val=[0xc0cf210e, 0x2dc7c94f]}, f_namelen=512, f_frsize=4096, f_flags=ST_VALID|ST_RDONLY|ST_NOSUID|ST_NODEV|ST_RELATIME}) = 0
fcntl(3, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
read(3, "[useranalysis]\nqcQVSSyiT2ir6bvb7"..., 3421) = 3421
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/6691kcgga355dnqcn3czar0g3fn2pxcj-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office/office6/cfgs/product_new.dat", O_RDONLY|O_CLOEXEC) = 3
fcntl(3, F_SETFD, FD_CLOEXEC)           = 0
fstat(3, {st_mode=S_IFREG|0444, st_size=600262, ...}) = 0
fstatfs(3, {f_type=BCACHEFS_SUPER_MAGIC, f_bsize=4096, f_blocks=113312460, f_bfree=72303743, f_bavail=71191377, f_files=1159036152, f_ffree=1156859892, f_fsid={val=[0xc0cf210e, 0x2dc7c94f]}, f_namelen=512, f_frsize=4096, f_flags=ST_VALID|ST_RDONLY|ST_NOSUID|ST_NODEV|ST_RELATIME}) = 0
fcntl(3, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
read(3, "[default]\n--xUMxdVaGUfZnNWWVP0SU"..., 600262) = 600262
brk(0x564989f2e000)                     = 0x564989f2e000
close(3)                                = 0
stat("/nix/store/6691kcgga355dnqcn3czar0g3fn2pxcj-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office/office6/libkso.so", {st_mode=S_IFREG|0555, st_size=60899976, ...}) = 0
getpid()                                = 52064
readlink("/proc/52064/exe", "/nix/store/6691kcgga355dnqcn3cza"..., 511) = 104
getpid()                                = 52064
openat(AT_FDCWD, "/proc/52064/cmdline", O_RDONLY) = 3
fstat(3, {st_mode=S_IFREG|0444, st_size=0, ...}) = 0
read(3, "opt/kingsoft/wps-office/office6/"..., 1024) = 35
read(3, "", 1024)                       = 0
openat(AT_FDCWD, "/home/u/.config/Kingsoft/Office.conf", O_RDONLY|O_CLOEXEC) = 4
fcntl(4, F_SETFD, FD_CLOEXEC)           = 0
fstat(4, {st_mode=S_IFREG|0644, st_size=5084, ...}) = 0
fstatfs(4, {f_type=BCACHEFS_SUPER_MAGIC, f_bsize=4096, f_blocks=113312460, f_bfree=72303743, f_bavail=71191377, f_files=1159036152, f_ffree=1156859892, f_fsid={val=[0xc0cf210e, 0x2dc7c94f]}, f_namelen=512, f_frsize=4096, f_flags=ST_VALID|ST_RELATIME}) = 0
fcntl(4, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
read(4, "[6.0]\ncommon\\PromeWindowCount=2\n"..., 5084) = 5084
close(4)                                = 0
openat(AT_FDCWD, "/home/u/.config/Kingsoft/Office.conf", O_RDONLY|O_CLOEXEC) = 4
fcntl(4, F_SETFD, FD_CLOEXEC)           = 0
fstat(4, {st_mode=S_IFREG|0644, st_size=5084, ...}) = 0
fstatfs(4, {f_type=BCACHEFS_SUPER_MAGIC, f_bsize=4096, f_blocks=113312460, f_bfree=72303743, f_bavail=71191377, f_files=1159036152, f_ffree=1156859892, f_fsid={val=[0xc0cf210e, 0x2dc7c94f]}, f_namelen=512, f_frsize=4096, f_flags=ST_VALID|ST_RELATIME}) = 0
fcntl(4, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
read(4, "[6.0]\ncommon\\PromeWindowCount=2\n"..., 5084) = 5084
close(4)                                = 0
access("/nix/store/6691kcgga355dnqcn3czar0g3fn2pxcj-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office/office6/libetmain.so", R_OK) = 0
getuid()                                = 1000
openat(AT_FDCWD, "/home/u/.config/Kingsoft/Office.conf", O_RDONLY|O_CLOEXEC) = 4
fcntl(4, F_SETFD, FD_CLOEXEC)           = 0
fstat(4, {st_mode=S_IFREG|0644, st_size=5084, ...}) = 0
fstatfs(4, {f_type=BCACHEFS_SUPER_MAGIC, f_bsize=4096, f_blocks=113312460, f_bfree=72303743, f_bavail=71191377, f_files=1159036152, f_ffree=1156859892, f_fsid={val=[0xc0cf210e, 0x2dc7c94f]}, f_namelen=512, f_frsize=4096, f_flags=ST_VALID|ST_RELATIME}) = 0
fcntl(4, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
read(4, "[6.0]\ncommon\\PromeWindowCount=2\n"..., 5084) = 5084
close(4)                                = 0
getpid()                                = 52064
getuid()                                = 1000
socket(AF_UNIX, SOCK_STREAM|SOCK_CLOEXEC|SOCK_NONBLOCK, 0) = 4
connect(4, {sa_family=AF_UNIX, sun_path="/var/run/nscd/socket"}, 110) = 0
sendto(4, "\2\0\0\0\v\0\0\0\7\0\0\0passwd\0", 19, MSG_NOSIGNAL, NULL, 0) = 19
poll([{fd=4, events=POLLIN|POLLERR|POLLHUP}], 1, 5000) = 1 ([{fd=4, revents=POLLIN|POLLHUP}])
recvmsg(4, {msg_name=NULL, msg_namelen=0, msg_iov=[{iov_base="", iov_len=7}, {iov_base="", iov_len=8}], msg_iovlen=2, msg_controllen=0, msg_flags=MSG_CMSG_CLOEXEC}, MSG_CMSG_CLOEXEC) = 0
close(4)                                = 0
socket(AF_UNIX, SOCK_STREAM|SOCK_CLOEXEC|SOCK_NONBLOCK, 0) = 4
connect(4, {sa_family=AF_UNIX, sun_path="/var/run/nscd/socket"}, 110) = 0
sendto(4, "\2\0\0\0\1\0\0\0\5\0\0\0001000\0", 17, MSG_NOSIGNAL, NULL, 0) = 17
poll([{fd=4, events=POLLIN|POLLERR|POLLHUP}], 1, 5000) = 1 ([{fd=4, revents=POLLIN|POLLHUP}])
read(4, "\2\0\0\0\1\0\0\0\2\0\0\0\2\0\0\0\350\3\0\0d\0\0\0\1\0\0\0\10\0\0\0"..., 36) = 36
read(4, "u\0x\0\0/home/u\0/run/current-system"..., 45) = 45
close(4)                                = 0
access("/home/u/.local/share/Kingsoft/daemon/1000_0.0_et", F_OK) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/home/u/.config/Kingsoft/Office.conf", O_RDONLY|O_CLOEXEC) = 4
fcntl(4, F_SETFD, FD_CLOEXEC)           = 0
fstat(4, {st_mode=S_IFREG|0644, st_size=5084, ...}) = 0
fstatfs(4, {f_type=BCACHEFS_SUPER_MAGIC, f_bsize=4096, f_blocks=113312460, f_bfree=72303743, f_bavail=71191377, f_files=1159036152, f_ffree=1156859892, f_fsid={val=[0xc0cf210e, 0x2dc7c94f]}, f_namelen=512, f_frsize=4096, f_flags=ST_VALID|ST_RELATIME}) = 0
fcntl(4, F_SETLKW, {l_type=F_RDLCK, l_whence=SEEK_SET, l_start=0, l_len=0}) = 0
read(4, "[6.0]\ncommon\\PromeWindowCount=2\n"..., 5084) = 5084
close(4)                                = 0
stat("/nix/store/6691kcgga355dnqcn3czar0g3fn2pxcj-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office/office6/libkso.so", {st_mode=S_IFREG|0555, st_size=60899976, ...}) = 0
clone(child_stack=NULL, flags=CLONE_CHILD_CLEARTID|CLONE_CHILD_SETTID|SIGCHLD, child_tidptr=0x7f17b0c1aa50) = 52065
strace: Process 52065 attached
[pid 52065] set_robust_list(0x7f17b0c1aa60, 24) = 0
[pid 52065] execve("/et", ["/et", "/prometheus"], 0x564989b4e700 /* 102 vars */) = -1 ENOENT (No such file or directory)
[pid 52064] exit_group(0)               = ?
[pid 52064] +++ exited with 0 +++
exit_group(0)                           = ?
+++ exited with 0 +++
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.6, NixOS, 25.11 (Xantusia), 25.11.20251031.2fb006b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/xjjq52iwslhz6lbc621a31v0nfdhr5ks-source`


### Notify maintainers

@mlatus @th0rgal @wineee @pokon548 @chillcicada


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/459415
