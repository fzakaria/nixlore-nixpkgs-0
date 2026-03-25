From: "AhmadFaraaj" <AhmadFaraaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Build_failure:_winboat_=E2=80=94_Go_1.26.1_fails_to_cross-c?= =?utf-8?q?ompile_for_x86=5F64-w64-mingw32?=
Date: Wed, 25 Mar 2026 15:42:29 +0000
Message-ID: <503112.c4127645429@nixpkgs.nixlore.dev>
In-Reply-To: <503112@nixpkgs.nixlore.dev>
References: <503112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503112#issuecomment-4127645429
X-GitHub-Login: AhmadFaraaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sudo nixos-rebuild switch --upgrade
unpacking 1 channels...
unpacking 1 channels...
building the system configuration...
these 16 derivations will be built:
  /nix/store/8pxj4fwgahxryf9chpi1bbw4rmwmzbmd-go-1.26.1.drv
  /nix/store/cl7b6h5b38j2cf6cj90kjvhzac8s74qn-winboat-guest-server-x86_64-w64-mingw32-0.9.0.drv
  /nix/store/xy3d5rg89lc2lbi8sdv8qwyfdkm526pv-winboat-0.9.0.drv
  /nix/store/2gnlwschp3ym0iyhjrqmmk043wvfwgj7-system-path.drv
  /nix/store/ws6vh9975gllzqkfd3ndkf028lrkb04q-dbus-1.drv
  /nix/store/p1x7ynn62a13b7ckgjk0p7gj0iq501h2-X-Restart-Triggers-dbus.drv
  /nix/store/4zzrs21fva73bpadgqv8v0w9iikwixi6-unit-dbus.service.drv
  /nix/store/mw20a1q43y2a9x66d9hggfhm48irq072-unit-accounts-daemon.service.drv
  /nix/store/s4dh4zxfw3v5153q6b2rx64vacvgymv2-X-Restart-Triggers-polkit.drv
  /nix/store/x4azb9m0di37sm3mwspq4ww7la02lyd8-unit-polkit.service.drv
  /nix/store/7d58s9lrvpcvqlx1knd554k4w0dz2l19-system-units.drv
  /nix/store/saxckms59qpipfa37w3sghlk6ypzksyk-unit-dbus.service.drv
  /nix/store/7i83b066z8gh3gz0qppn47i5rqg8xnyp-user-units.drv
  /nix/store/vpxq8iabnfajzb3d8zc4g1k8j831nabv-etc.drv
  /nix/store/25dckpvs0bnj8bihm674hja8mrk6wsip-activate.drv
  /nix/store/vq8dhzacj6783ajcwph30zah0zzai3lm-nixos-system-nixos-26.05pre967235.6c9a78c09ff4.drv
building '/nix/store/8pxj4fwgahxryf9chpi1bbw4rmwmzbmd-go-1.26.1.drv'...
structuredAttrs is enabled
Running phase: unpackPhase
unpacking source archive /nix/store/b3iyrfl5d63q3pz7zdssap7rn0y740is-go1.26.1.src.tar.gz
source root is go
setting SOURCE_DATE_EPOCH to timestamp 1772743511 of file "go/test/zerosize.go"
Running phase: patchPhase
applying patch /nix/store/58h26pzb3xf1j3bp5dbvq1i91jd6qkyi-iana-etc-1.25.patch
patching file src/net/lookup_unix.go
patching file src/net/port_unix.go
applying patch /nix/store/jabn1ygdnia1qh609fhlv9l22d64ikki-mailcap-1.17.patch
patching file src/mime/type_unix.go
Hunk #1 succeeded at 25 (offset -1 lines).
applying patch /nix/store/saqfaak77h30lr5hrsdbzbp59s5iffl2-tzdata-1.19.patch
patching file src/time/zoneinfo_unix.go
Hunk #1 succeeded at 19 with fuzz 2 (offset 1 line).
applying patch /nix/store/x48d0s4gns4jrck6qkwrpqn7nh9ygpx6-remove-tools-1.11.patch
patching file src/go/build/build.go
Hunk #1 succeeded at 2027 (offset 319 lines).
patching file src/runtime/extern.go
Hunk #1 succeeded at 367 with fuzz 2 (offset 138 lines).
applying patch /nix/store/yrgw8jl365x0mqxwx57fdqnc2v0awcmb-go_no_vendor_checks-1.26.patch
patching file src/cmd/go/internal/modload/import.go
patching file src/cmd/go/internal/modload/vendor.go
applying patch /nix/store/0vg12vdgqd6s5wxajyglqa9y63rk58pf-go-env-go_ldso.patch
patching file src/cmd/dist/buildruntime.go
patching file src/cmd/link/internal/ld/elf.go
Hunk #1 succeeded at 1823 (offset -104 lines).
patching file src/internal/buildcfg/cfg.go
patching script interpreter paths in .
./lib/time/update.bash: interpreter directive changed from "#!/bin/bash" to "/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash"
./lib/wasm/go_js_wasm_exec: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash"
./lib/wasm/go_wasip1_wasm_exec: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash"
./misc/ios/clangwrap.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/sh"
./src/all.bash: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash"
./src/bootstrap.bash: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash"
./src/buildall.bash: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash"
./src/clean.bash: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash"
./src/cmd/compile/internal/ssa/_gen/cover.bash: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash"
./src/cmd/vendor/golang.org/x/sys/plan9/mkall.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash"
./src/cmd/vendor/golang.org/x/sys/plan9/mkerrors.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash"
./src/cmd/vendor/golang.org/x/sys/plan9/mksysnum_plan9.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/sh"
./src/cmd/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash"
./src/cmd/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash"
./src/cmd/vendor/golang.org/x/sys/windows/mkerrors.bash: interpreter directive changed from "#!/bin/bash" to "/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash"
./src/cmd/vendor/golang.org/x/sys/windows/mkknownfolderids.bash: interpreter directive changed from "#!/bin/bash" to "/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash"
./src/cmd/vendor/golang.org/x/tools/internal/diff/lcs/git.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash"
./src/cmp.bash: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash"
./src/crypto/internal/boring/build-boring.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash"
./src/crypto/internal/boring/build-goboring.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash"
./src/crypto/internal/boring/build.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash"
./src/go/doc/comment/mkstd.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash"
./src/make.bash: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash"
./src/race.bash: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash"
./src/run.bash: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash"
./src/runtime/race/mkcgo.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash"
./src/simd/archsimd/_gen/simdgen/etetest.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash"
./src/syscall/mkall.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash"
./src/syscall/mkerrors.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash"
./src/syscall/mksysnum_plan9.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/sh"
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
real-time non-blocking time  (microseconds, -R) unlimited
core file size              (blocks, -c) 0
data seg size               (kbytes, -d) unlimited
scheduling priority                 (-e) 0
file size                   (blocks, -f) unlimited
pending signals                     (-i) 29307
max locked memory           (kbytes, -l) 8192
max memory size             (kbytes, -m) unlimited
open files                          (-n) 1024
pipe size                (512 bytes, -p) 8
POSIX message queues         (bytes, -q) 819200
real-time priority                  (-r) 0
stack size                  (kbytes, -s) 8192
cpu time                   (seconds, -t) unlimited
max user processes                  (-u) 29307
virtual memory              (kbytes, -v) unlimited
file locks                          (-x) unlimited
/build/go/src /build/go
Building Go cmd/dist using /nix/store/ad956r80yjynjrjy2rlbx5fppglcjqgp-go-1.24.13-linux-amd64-bootstrap/share/go. (go1.24.13 linux/amd64)
# _/build/go/src/cmd/dist
loadinternal: cannot find runtime/cgo
Building Go toolchain1 using /nix/store/ad956r80yjynjrjy2rlbx5fppglcjqgp-go-1.24.13-linux-amd64-bootstrap/share/go.
# bootstrap/cmd/asm
loadinternal: cannot find runtime/cgo
# bootstrap/cmd/cgo
loadinternal: cannot find runtime/cgo
# bootstrap/cmd/link
loadinternal: cannot find runtime/cgo
# bootstrap/cmd/compile
loadinternal: cannot find runtime/cgo
Building Go bootstrap cmd/go (go_bootstrap) using Go toolchain1.
warning: unable to find runtime/cgo.a
Building Go toolchain2 using go_bootstrap and Go toolchain1.
# cmd/asm
loadinternal: cannot find runtime/cgo
# cmd/cgo
loadinternal: cannot find runtime/cgo
# cmd/preprofile
loadinternal: cannot find runtime/cgo
# cmd/link
loadinternal: cannot find runtime/cgo
# cmd/compile
loadinternal: cannot find runtime/cgo
Building Go toolchain3 using go_bootstrap and Go toolchain2.
# cmd/cgo
loadinternal: cannot find runtime/cgo
# cmd/asm
loadinternal: cannot find runtime/cgo
# cmd/preprofile
loadinternal: cannot find runtime/cgo
# cmd/link
loadinternal: cannot find runtime/cgo
# cmd/compile
loadinternal: cannot find runtime/cgo
Building commands for host, linux/amd64.
# cmd/asm
loadinternal: cannot find runtime/cgo
# cmd/cgo
loadinternal: cannot find runtime/cgo
# cmd/gofmt
loadinternal: cannot find runtime/cgo
# cmd/compile
loadinternal: cannot find runtime/cgo
# cmd/cover
loadinternal: cannot find runtime/cgo
# cmd/preprofile
loadinternal: cannot find runtime/cgo
# cmd/link
loadinternal: cannot find runtime/cgo
# cmd/fix
loadinternal: cannot find runtime/cgo
# cmd/vet
loadinternal: cannot find runtime/cgo
# cmd/go
loadinternal: cannot find runtime/cgo
Building packages and commands for target, windows/amd64.
# cmd/asm
loadinternal: cannot find runtime/cgo
/build/go/pkg/tool/linux_amd64/link: running x86_64-w64-mingw32-gcc failed: exit status 1
/nix/store/3y1nfkx8q009pkhz89w6mvkad76m7rw4-x86_64-w64-mingw32-gcc-wrapper-15.2.0/bin/x86_64-w64-mingw32-gcc -m64 -Wl,-S -mconsole -Wl,--tsaware -Wl,--nxcompat -Wl,--major-os-version=6 -Wl,
--minor-os-version=1 -Wl,--major-subsystem-version=6 -Wl,--minor-subsystem-version=1 -Wl,--dynamicbase -Wl,--high-entropy-va -o $WORK/b323/exe/a.out.exe /build/go-link-4188175974/export_fil
e.def -Wl,--no-insert-timestamp /build/go-link-4188175974/go.o -Wl,-T,/build/go-link-4188175974/fix_debug_gdb_scripts.ld -Wl,--start-group -lmingwex -lmingw32 -Wl,--end-group -lkernel32
/nix/store/76ayrcgqj4430szvd9wgbgq6znnxsvc0-x86_64-w64-mingw32-binutils-2.44/bin/x86_64-w64-mingw32-ld: cannot export _cgo_stub_export: symbol not defined
collect2: error: ld returned 1 exit status

# cmd/gofmt
loadinternal: cannot find runtime/cgo
/build/go/pkg/tool/linux_amd64/link: running x86_64-w64-mingw32-gcc failed: exit status 1
/nix/store/3y1nfkx8q009pkhz89w6mvkad76m7rw4-x86_64-w64-mingw32-gcc-wrapper-15.2.0/bin/x86_64-w64-mingw32-gcc -m64 -Wl,-S -mconsole -Wl,--tsaware -Wl,--nxcompat -Wl,--major-os-version=6 -Wl,
--minor-os-version=1 -Wl,--major-subsystem-version=6 -Wl,--minor-subsystem-version=1 -Wl,--dynamicbase -Wl,--high-entropy-va -o $WORK/b321/exe/a.out.exe /build/go-link-2359767902/export_fil
e.def -Wl,--no-insert-timestamp /build/go-link-2359767902/go.o -Wl,-T,/build/go-link-2359767902/fix_debug_gdb_scripts.ld -Wl,--start-group -lmingwex -lmingw32 -Wl,--end-group -lkernel32
/nix/store/76ayrcgqj4430szvd9wgbgq6znnxsvc0-x86_64-w64-mingw32-binutils-2.44/bin/x86_64-w64-mingw32-ld: cannot export _cgo_stub_export: symbol not defined
collect2: error: ld returned 1 exit status

# cmd/cgo
loadinternal: cannot find runtime/cgo
/build/go/pkg/tool/linux_amd64/link: running x86_64-w64-mingw32-gcc failed: exit status 1
/nix/store/3y1nfkx8q009pkhz89w6mvkad76m7rw4-x86_64-w64-mingw32-gcc-wrapper-15.2.0/bin/x86_64-w64-mingw32-gcc -m64 -Wl,-S -mconsole -Wl,--tsaware -Wl,--nxcompat -Wl,--major-os-version=6 -Wl,
--minor-os-version=1 -Wl,--major-subsystem-version=6 -Wl,--minor-subsystem-version=1 -Wl,--dynamicbase -Wl,--high-entropy-va -o $WORK/b343/exe/a.out.exe /build/go-link-4236712977/export_fil
e.def -Wl,--no-insert-timestamp /build/go-link-4236712977/go.o -Wl,-T,/build/go-link-4236712977/fix_debug_gdb_scripts.ld -Wl,--start-group -lmingwex -lmingw32 -Wl,--end-group -lkernel32
/nix/store/76ayrcgqj4430szvd9wgbgq6znnxsvc0-x86_64-w64-mingw32-binutils-2.44/bin/x86_64-w64-mingw32-ld: cannot export _cgo_stub_export: symbol not defined
collect2: error: ld returned 1 exit status

# cmd/go
loadinternal: cannot find runtime/cgo
/build/go/pkg/tool/linux_amd64/link: running x86_64-w64-mingw32-gcc failed: exit status 1
/nix/store/3y1nfkx8q009pkhz89w6mvkad76m7rw4-x86_64-w64-mingw32-gcc-wrapper-15.2.0/bin/x86_64-w64-mingw32-gcc -m64 -Wl,-S -mconsole -Wl,--tsaware -Wl,--nxcompat -Wl,--major-os-version=6 -Wl,
--minor-os-version=1 -Wl,--major-subsystem-version=6 -Wl,--minor-subsystem-version=1 -Wl,--dynamicbase -Wl,--high-entropy-va -o $WORK/b001/exe/a.out.exe /build/go-link-1779048718/export_fil
e.def -Wl,--no-insert-timestamp /build/go-link-1779048718/go.o -Wl,-T,/build/go-link-1779048718/fix_debug_gdb_scripts.ld -Wl,--start-group -lmingwex -lmingw32 -Wl,--end-group -lkernel32
/nix/store/76ayrcgqj4430szvd9wgbgq6znnxsvc0-x86_64-w64-mingw32-binutils-2.44/bin/x86_64-w64-mingw32-ld: cannot export _cgo_stub_export: symbol not defined
collect2: error: ld returned 1 exit status

# cmd/cover
loadinternal: cannot find runtime/cgo
/build/go/pkg/tool/linux_amd64/link: running x86_64-w64-mingw32-gcc failed: exit status 1
/nix/store/3y1nfkx8q009pkhz89w6mvkad76m7rw4-x86_64-w64-mingw32-gcc-wrapper-15.2.0/bin/x86_64-w64-mingw32-gcc -m64 -Wl,-S -mconsole -Wl,--tsaware -Wl,--nxcompat -Wl,--major-os-version=6 -Wl,
--minor-os-version=1 -Wl,--major-subsystem-version=6 -Wl,--minor-subsystem-version=1 -Wl,--dynamicbase -Wl,--high-entropy-va -o $WORK/b577/exe/a.out.exe /build/go-link-4163873385/export_fil
e.def -Wl,--no-insert-timestamp /build/go-link-4163873385/go.o -Wl,-T,/build/go-link-4163873385/fix_debug_gdb_scripts.ld -Wl,--start-group -lmingwex -lmingw32 -Wl,--end-group -lkernel32
/nix/store/76ayrcgqj4430szvd9wgbgq6znnxsvc0-x86_64-w64-mingw32-binutils-2.44/bin/x86_64-w64-mingw32-ld: cannot export _cgo_stub_export: symbol not defined
collect2: error: ld returned 1 exit status

# cmd/preprofile
loadinternal: cannot find runtime/cgo
/build/go/pkg/tool/linux_amd64/link: running x86_64-w64-mingw32-gcc failed: exit status 1
/nix/store/3y1nfkx8q009pkhz89w6mvkad76m7rw4-x86_64-w64-mingw32-gcc-wrapper-15.2.0/bin/x86_64-w64-mingw32-gcc -m64 -Wl,-S -mconsole -Wl,--tsaware -Wl,--nxcompat -Wl,--major-os-version=6 -Wl,
--minor-os-version=1 -Wl,--major-subsystem-version=6 -Wl,--minor-subsystem-version=1 -Wl,--dynamicbase -Wl,--high-entropy-va -o $WORK/b654/exe/a.out.exe /build/go-link-1390693873/export_fil
e.def -Wl,--no-insert-timestamp /build/go-link-1390693873/go.o -Wl,-T,/build/go-link-1390693873/fix_debug_gdb_scripts.ld -Wl,--start-group -lmingwex -lmingw32 -Wl,--end-group -lkernel32
/nix/store/76ayrcgqj4430szvd9wgbgq6znnxsvc0-x86_64-w64-mingw32-binutils-2.44/bin/x86_64-w64-mingw32-ld: cannot export _cgo_stub_export: symbol not defined
collect2: error: ld returned 1 exit status

# cmd/fix
loadinternal: cannot find runtime/cgo
/build/go/pkg/tool/linux_amd64/link: running x86_64-w64-mingw32-gcc failed: exit status 1
/nix/store/3y1nfkx8q009pkhz89w6mvkad76m7rw4-x86_64-w64-mingw32-gcc-wrapper-15.2.0/bin/x86_64-w64-mingw32-gcc -m64 -Wl,-S -mconsole -Wl,--tsaware -Wl,--nxcompat -Wl,--major-os-version=6 -Wl,
--minor-os-version=1 -Wl,--major-subsystem-version=6 -Wl,--minor-subsystem-version=1 -Wl,--dynamicbase -Wl,--high-entropy-va -o $WORK/b587/exe/a.out.exe /build/go-link-2711332623/export_fil
e.def -Wl,--no-insert-timestamp /build/go-link-2711332623/go.o -Wl,-T,/build/go-link-2711332623/fix_debug_gdb_scripts.ld -Wl,--start-group -lmingwex -lmingw32 -Wl,--end-group -lkernel32
/nix/store/76ayrcgqj4430szvd9wgbgq6znnxsvc0-x86_64-w64-mingw32-binutils-2.44/bin/x86_64-w64-mingw32-ld: cannot export _cgo_stub_export: symbol not defined
collect2: error: ld returned 1 exit status

# cmd/link
loadinternal: cannot find runtime/cgo
/build/go/pkg/tool/linux_amd64/link: running x86_64-w64-mingw32-gcc failed: exit status 1
/nix/store/3y1nfkx8q009pkhz89w6mvkad76m7rw4-x86_64-w64-mingw32-gcc-wrapper-15.2.0/bin/x86_64-w64-mingw32-gcc -m64 -Wl,-S -mconsole -Wl,--tsaware -Wl,--nxcompat -Wl,--major-os-version=6 -Wl,
--minor-os-version=1 -Wl,--major-subsystem-version=6 -Wl,--minor-subsystem-version=1 -Wl,--dynamicbase -Wl,--high-entropy-va -o $WORK/b633/exe/a.out.exe /build/go-link-574263732/export_file
.def -Wl,--no-insert-timestamp /build/go-link-574263732/go.o -Wl,-T,/build/go-link-574263732/fix_debug_gdb_scripts.ld -Wl,--start-group -lmingwex -lmingw32 -Wl,--end-group -lkernel32
/nix/store/76ayrcgqj4430szvd9wgbgq6znnxsvc0-x86_64-w64-mingw32-binutils-2.44/bin/x86_64-w64-mingw32-ld: cannot export _cgo_stub_export: symbol not defined
collect2: error: ld returned 1 exit status

# cmd/vet
loadinternal: cannot find runtime/cgo
/build/go/pkg/tool/linux_amd64/link: running x86_64-w64-mingw32-gcc failed: exit status 1
/nix/store/3y1nfkx8q009pkhz89w6mvkad76m7rw4-x86_64-w64-mingw32-gcc-wrapper-15.2.0/bin/x86_64-w64-mingw32-gcc -m64 -Wl,-S -mconsole -Wl,--tsaware -Wl,--nxcompat -Wl,--major-os-version=6 -Wl,
--minor-os-version=1 -Wl,--major-subsystem-version=6 -Wl,--minor-subsystem-version=1 -Wl,--dynamicbase -Wl,--high-entropy-va -o $WORK/b657/exe/a.out.exe /build/go-link-3602100058/export_fil
e.def -Wl,--no-insert-timestamp /build/go-link-3602100058/go.o -Wl,-T,/build/go-link-3602100058/fix_debug_gdb_scripts.ld -Wl,--start-group -lmingwex -lmingw32 -Wl,--end-group -lkernel32
/nix/store/76ayrcgqj4430szvd9wgbgq6znnxsvc0-x86_64-w64-mingw32-binutils-2.44/bin/x86_64-w64-mingw32-ld: cannot export _cgo_stub_export: symbol not defined
collect2: error: ld returned 1 exit status

# cmd/compile
loadinternal: cannot find runtime/cgo
/build/go/pkg/tool/linux_amd64/link: running x86_64-w64-mingw32-gcc failed: exit status 1
/nix/store/3y1nfkx8q009pkhz89w6mvkad76m7rw4-x86_64-w64-mingw32-gcc-wrapper-15.2.0/bin/x86_64-w64-mingw32-gcc -m64 -Wl,-S -mconsole -Wl,--tsaware -Wl,--nxcompat -Wl,--major-os-version=6 -Wl,
--minor-os-version=1 -Wl,--major-subsystem-version=6 -Wl,--minor-subsystem-version=1 -Wl,--dynamicbase -Wl,--high-entropy-va -o $WORK/b345/exe/a.out.exe /build/go-link-3804429119/export_fil
e.def -Wl,--no-insert-timestamp /build/go-link-3804429119/go.o -Wl,-T,/build/go-link-3804429119/fix_debug_gdb_scripts.ld -Wl,--start-group -lmingwex -lmingw32 -Wl,--end-group -lkernel32
/nix/store/76ayrcgqj4430szvd9wgbgq6znnxsvc0-x86_64-w64-mingw32-binutils-2.44/bin/x86_64-w64-mingw32-ld: cannot export _cgo_stub_export: symbol not defined
collect2: error: ld returned 1 exit status

go tool dist: FAILED: /build/go/pkg/tool/linux_amd64/go_bootstrap install cmd/go cmd/gofmt cmd/asm cmd/cgo cmd/compile cmd/cover cmd/fix cmd/link cmd/preprofile cmd/vet: exit status 1
error: Cannot build '/nix/store/8pxj4fwgahxryf9chpi1bbw4rmwmzbmd-go-1.26.1.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/pm0rpaqfn0nvxdp7k6yh4srydksw2zfz-go-1.26.1
error: Cannot build '/nix/store/cl7b6h5b38j2cf6cj90kjvhzac8s74qn-winboat-guest-server-x86_64-w64-mingw32-0.9.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/bdyviii0m5k3gyd2ld6qnp0d331312ip-winboat-guest-server-x86_64-w64-mingw32-0.9.0
error: Cannot build '/nix/store/xy3d5rg89lc2lbi8sdv8qwyfdkm526pv-winboat-0.9.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/nfp36kf5ff0qx8p4g0jkyf2v9mpzqayx-winboat-0.9.0
error: Cannot build '/nix/store/2gnlwschp3ym0iyhjrqmmk043wvfwgj7-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/05x1800liv4fg82kvzm9vafrqpwmkjhl-system-path
error: Cannot build '/nix/store/vq8dhzacj6783ajcwph30zah0zzai3lm-nixos-system-nixos-26.05pre967235.6c9a78c09ff4.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/5dn82alxz50fgsllmgfrvvhmi58ihb2d-nixos-system-nixos-26.05pre967235.6c9a78c09ff4
Command 'nix-build '<nixpkgs/nixos>' --attr config.system.build.toplevel --no-out-link' returned non-zero exit status 100.
