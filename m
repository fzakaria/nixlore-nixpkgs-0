From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: makemkv
Date: Thu, 13 Aug 2026 21:29:30 +0000
Message-ID: <552429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/552429
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

- Build `makemkv`

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Running phase: qtPreHook
@nix { "action": "setPhase", "phase": "qtPreHook" }
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/z1ajwg9ws10yhlqb53pq10fvg31cpkqf-makemkv-bin-1.18.4.tar.gz
unpacking source archive /nix/store/5v16idarmlyl352amxd62q4jxlriys58-makemkv-oss-1.18.4.tar.gz
source root is makemkv-oss-1.18.4
setting SOURCE_DATE_EPOCH to timestamp 1781392007 of file "makemkv-oss-1.18.4/configure"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/i6visjm4fvzr8pdks123h22r68pda59q-r13y.patch
patching file Makefile.in
applying patch /nix/store/znsayaaih6kwcz2gw8wa9m4jqjcylzac-app-id.patch
patching file makemkvgui/src/main.cpp
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Updating Autotools / GNU config script to a newer upstream version: ./autoxxx/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./autoxxx/config.guess
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
fixing libtool script ./autoxxx/ltmain.sh
./configure
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/byi2zpy2bgcf3dr6y0l8m50rmjj8z7q1-bash-5.3p15/bin/sh"
configure flags: --disable-static --prefix=/nix/store/055wdsssky1qdv8756f763k9ms63jrml-makemkv-1.18.4
checking build system type... x86_64-pc-linux-gnu
checking host system type... x86_64-pc-linux-gnu
checking target system type... x86_64-pc-linux-gnu
checking how to print strings... printf
checking for gcc... gcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether the compiler supports GNU C... yes
checking whether gcc accepts -g... yes
checking for gcc option to enable C11 features... none needed
checking for a sed that does not truncate output... /nix/store/rxd8p6g4k4s0sx4q1szmzvp9rsmhmfys-gnused-4.10/bin/sed
checking for grep that handles long lines and -e... /nix/store/4dgym2zhac9vy0vrih4gsplh0wpfl13m-gnugrep-3.12/bin/grep
checking for egrep... /nix/store/4dgym2zhac9vy0vrih4gsplh0wpfl13m-gnugrep-3.12/bin/grep -E
checking for fgrep... /nix/store/4dgym2zhac9vy0vrih4gsplh0wpfl13m-gnugrep-3.12/bin/grep -F
checking for ld used by gcc... ld
checking if the linker (ld) is GNU ld... yes
checking for BSD- or MS-compatible name lister (nm)... nm
checking the name lister (nm) interface... BSD nm
checking whether ln -s works... yes
checking the maximum length of command line arguments... 1572864
checking how to convert x86_64-pc-linux-gnu file names to x86_64-pc-linux-gnu format... func_convert_file_noop
checking how to convert x86_64-pc-linux-gnu file names to toolchain format... func_convert_file_noop
checking for ld option to reload object files... -r
checking for file... file
checking for objdump... objdump
checking how to recognize dependent libraries... (cached) pass_all
checking for dlltool... no
checking how to associate runtime and link libraries... printf %s\n
checking for archiver @FILE support... @
checking for strip... strip
checking for ranlib... ranlib
checking for gawk... gawk
checking command to parse nm output from gcc object... ok
checking for sysroot... no
checking for a working dd... /nix/store/97d5ygrvqj55f4nx1x34wfdcc7qn11c0-coreutils-9.11/bin/dd
checking how to truncate binary pipes... /nix/store/97d5ygrvqj55f4nx1x34wfdcc7qn11c0-coreutils-9.11/bin/dd bs=4096 count=1
checking for mt... no
checking if : is a manifest tool... no
checking for stdio.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for strings.h... yes
checking for sys/stat.h... yes
checking for sys/types.h... yes
checking for unistd.h... yes
checking for dlfcn.h... yes
checking for objdir... .libs
checking if gcc supports -fno-rtti -fno-exceptions... no
checking for gcc option to produce PIC... -fPIC -DPIC
checking if gcc PIC flag -fPIC -DPIC works... yes
checking if gcc static flag -static works... no
checking if gcc supports -c -o file.o... yes
checking if gcc supports -c -o file.o... (cached) yes
checking whether the gcc linker (ld -m elf_x86_64) supports shared libraries... yes
checking whether -lc should be explicitly linked in... no
checking dynamic linker characteristics... GNU/Linux ld.so
checking how to hardcode library paths into programs... immediate
checking whether stripping libraries is possible... yes
checking if libtool supports shared libraries... yes
checking whether to build shared libraries... yes
checking whether to build static libraries... no
checking for gcc... (cached) gcc
checking whether the compiler supports GNU C... (cached) yes
checking whether gcc accepts -g... (cached) yes
checking for gcc option to enable C11 features... (cached) none needed
checking whether the compiler supports GNU C++... yes
checking whether g++ accepts -g... yes
checking for g++ option to enable C++11 features... none needed
checking how to run the C++ preprocessor... g++ -E
checking for ld used by g++... ld -m elf_x86_64
checking if the linker (ld -m elf_x86_64) is GNU ld... yes
checking whether the g++ linker (ld -m elf_x86_64) supports shared libraries... yes
/nix/store/4dgym2zhac9vy0vrih4gsplh0wpfl13m-gnugrep-3.12/bin/grep: warning: stray \ before -
checking for g++ option to produce PIC... -fPIC -DPIC
checking if g++ PIC flag -fPIC -DPIC works... yes
checking if g++ static flag -static works... no
checking if g++ supports -c -o file.o... yes
checking if g++ supports -c -o file.o... (cached) yes
checking whether the g++ linker (ld -m elf_x86_64) supports shared libraries... yes
checking dynamic linker characteristics... (cached) GNU/Linux ld.so
checking how to hardcode library paths into programs... immediate
checking for -objcopy... objcopy
checking for -ld... ld -m elf_x86_64
checking for a BSD-compatible install... /nix/store/97d5ygrvqj55f4nx1x34wfdcc7qn11c0-coreutils-9.11/bin/install -c
checking whether g++ supports C++11 features with -std=c++11... yes
checking for zlib.h... yes
checking for compress2 in -lz... yes
checking for openssl/opensslconf.h... yes
checking for AES_encrypt in -lcrypto... yes
checking for expat.h... yes
checking for XML_ParserCreate in -lexpat... yes
checking pkg-config is at least version 0.9.0... yes
checking for libavcodec libavutil... yes
checking for gcc options needed to detect all undeclared functions... none needed
checking whether LIBAVCODEC_VERSION_MAJOR is declared... yes
checking LIBAVCODEC_VERSION_MAJOR... 63
checking whether avcodec_send_frame is declared... yes
checking for struct AVChannelLayout... yes
checking for av_log_format_line... yes
checking for AVCodecParserContext.duration... yes
checking for av_codec_iterate... yes
checking for Qt5Core Qt5Gui Qt5Widgets Qt5DBus... yes
configure: creating ./config.status
config.status: creating Makefile
config.status: creating libffabi/src/ffabicfg.h
config.status: executing libtool commands
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j32 SHELL=/nix/store/byi2zpy2bgcf3dr6y0l8m50rmjj8z7q1-bash-5.3p15/bin/bash
mkdir -p out
g++ -std=c++11 -g -O2 -g -O2 -D_linux_ -Wno-deprecated-declarations  -D_REENTRANT -shared -Wl,-z,defs -oout/libdriveio.so.0.full -I./libdriveio/inc libdriveio/src/infolist.cpp libdriveio/src/scsihlp.cpp libdriveio/src/srlist.cpp libdriveio/src/stdquery.cpp libdriveio/src/tipclient.cpp libdriveio/src/tipcommon.cpp libdriveio/src/tipserver.cpp \
-fPIC -Xlinker -dy -Xlinker --version-script=libdriveio/src/libdriveio.vers \
-Xlinker -soname=libdriveio.so.0 -lc -lstdc++
mkdir -p tmp
mkdir -p tmp/libabi/src/
mkdir -p tmp/libabi/src/
mkdir -p tmp/libabi/src/
mkdir -p tmp/libabi/src/
mkdir -p tmp/libabi/src/
mkdir -p tmp/libabi/src/
echo "#define BUILDINFO_ARCH_NAME \"x86_64-unknown-linux-gnu\"" >> tmp/gen_buildinfo.h
mkdir -p tmp/libffabi/src/
gcc -c -g -O2 -D_linux_ -Wno-deprecated-declarations  -D_GNU_SOURCE -D_REENTRANT -otmp/libabi/src/ossl_aes.c.o -I./libabi/inc -I./libffabi/inc \
-DHAVE_BUILDINFO_H -Itmp -I/nix/store/zi7hs9vvxgx6ld1lyyk6szswdy39xgmp-ffmpeg-9.0-dev/include -fPIC libabi/src/ossl_aes.c
gcc -c -g -O2 -D_linux_ -Wno-deprecated-declarations  -D_GNU_SOURCE -D_REENTRANT -otmp/libabi/src/ossl_sha.c.o -I./libabi/inc -I./libffabi/inc \
-DHAVE_BUILDINFO_H -Itmp -I/nix/store/zi7hs9vvxgx6ld1lyyk6szswdy39xgmp-ffmpeg-9.0-dev/include -fPIC libabi/src/ossl_sha.c
gcc -c -g -O2 -D_linux_ -Wno-deprecated-declarations  -D_GNU_SOURCE -D_REENTRANT -otmp/libabi/src/ossl_ec.c.o -I./libabi/inc -I./libffabi/inc \
-DHAVE_BUILDINFO_H -Itmp -I/nix/store/zi7hs9vvxgx6ld1lyyk6szswdy39xgmp-ffmpeg-9.0-dev/include -fPIC libabi/src/ossl_ec.c
gcc -c -g -O2 -D_linux_ -Wno-deprecated-declarations  -D_GNU_SOURCE -D_REENTRANT -otmp/libabi/src/zlib.c.o -I./libabi/inc -I./libffabi/inc \
-DHAVE_BUILDINFO_H -Itmp -I/nix/store/zi7hs9vvxgx6ld1lyyk6szswdy39xgmp-ffmpeg-9.0-dev/include -fPIC libabi/src/zlib.c
mkdir -p tmp/libffabi/src/
gcc -c -g -O2 -D_linux_ -Wno-deprecated-declarations  -D_GNU_SOURCE -D_REENTRANT -otmp/libabi/src/xpat.c.o -I./libabi/inc -I./libffabi/inc \
-DHAVE_BUILDINFO_H -Itmp -I/nix/store/zi7hs9vvxgx6ld1lyyk6szswdy39xgmp-ffmpeg-9.0-dev/include -fPIC libabi/src/xpat.c
echo "#define BUILDINFO_BUILD_DATE \"Sat Jun 13 23:06:47 UTC 2026\"" >> tmp/gen_buildinfo.h
mkdir -p tmp/libffabi/src/
mkdir -p tmp/libffabi/src/
gcc -c -g -O2 -D_linux_ -Wno-deprecated-declarations  -D_GNU_SOURCE -D_REENTRANT -otmp/libabi/src/libm.c.o -I./libabi/inc -I./libffabi/inc \
-DHAVE_BUILDINFO_H -Itmp -I/nix/store/zi7hs9vvxgx6ld1lyyk6szswdy39xgmp-ffmpeg-9.0-dev/include -fPIC libabi/src/libm.c
gcc -c -g -O2 -D_linux_ -Wno-deprecated-declarations  -D_GNU_SOURCE -D_REENTRANT -otmp/libffabi/src/ffabi.c.o -I./libabi/inc -I./libffabi/inc \
-DHAVE_BUILDINFO_H -Itmp -I/nix/store/zi7hs9vvxgx6ld1lyyk6szswdy39xgmp-ffmpeg-9.0-dev/include -fPIC libffabi/src/ffabi.c
mkdir -p tmp/libffabi/src/
gcc -c -g -O2 -D_linux_ -Wno-deprecated-declarations  -D_GNU_SOURCE -D_REENTRANT -otmp/libffabi/src/mlp.c.o -I./libabi/inc -I./libffabi/inc \
-DHAVE_BUILDINFO_H -Itmp -I/nix/store/zi7hs9vvxgx6ld1lyyk6szswdy39xgmp-ffmpeg-9.0-dev/include -fPIC libffabi/src/mlp.c
mkdir -p tmp/libffabi/src/
mkdir -p tmp/libffabi/src/
mkdir -p tmp
gcc -c -g -O2 -D_linux_ -Wno-deprecated-declarations  -D_GNU_SOURCE -D_REENTRANT -otmp/libffabi/src/log.c.o -I./libabi/inc -I./libffabi/inc \
-DHAVE_BUILDINFO_H -Itmp -I/nix/store/zi7hs9vvxgx6ld1lyyk6szswdy39xgmp-ffmpeg-9.0-dev/include -fPIC libffabi/src/log.c
gcc -c -g -O2 -D_linux_ -Wno-deprecated-declarations  -D_GNU_SOURCE -D_REENTRANT -otmp/libffabi/src/audio_convert.c.o -I./libabi/inc -I./libffabi/inc \
-DHAVE_BUILDINFO_H -Itmp -I/nix/store/zi7hs9vvxgx6ld1lyyk6szswdy39xgmp-ffmpeg-9.0-dev/include -fPIC libffabi/src/audio_convert.c
mkdir -p tmp
gcc -c -g -O2 -D_linux_ -Wno-deprecated-declarations  -D_GNU_SOURCE -D_REENTRANT -otmp/libffabi/src/audio_mix.c.o -I./libabi/inc -I./libffabi/inc \
-DHAVE_BUILDINFO_H -Itmp -I/nix/store/zi7hs9vvxgx6ld1lyyk6szswdy39xgmp-ffmpeg-9.0-dev/include -fPIC libffabi/src/audio_mix.c
mkdir -p tmp
gcc -c -g -O2 -D_linux_ -Wno-deprecated-declarations  -D_GNU_SOURCE -D_REENTRANT -otmp/libffabi/src/audio_mix_matrix.c.o -I./libabi/inc -I./libffabi/inc \
-DHAVE_BUILDINFO_H -Itmp -I/nix/store/zi7hs9vvxgx6ld1lyyk6szswdy39xgmp-ffmpeg-9.0-dev/include -fPIC libffabi/src/audio_mix_matrix.c
mkdir -p tmp
gcc -c -g -O2 -D_linux_ -Wno-deprecated-declarations  -D_GNU_SOURCE -D_REENTRANT -otmp/libffabi/src/mpegaudiodecheader.c.o -I./libabi/inc -I./libffabi/inc \
-DHAVE_BUILDINFO_H -Itmp -I/nix/store/zi7hs9vvxgx6ld1lyyk6szswdy39xgmp-ffmpeg-9.0-dev/include -fPIC libffabi/src/mpegaudiodecheader.c
/nix/store/6fpbxpz5s96drl8al7bj1nam5p1rhjxq-qtbase-5.15.19-dev/bin/moc -o tmp/moc_mainwnd.cpp makemkvgui/src/mainwnd.h
mkdir -p tmp
mkdir -p tmp
/nix/store/6fpbxpz5s96drl8al7bj1nam5p1rhjxq-qtbase-5.15.19-dev/bin/moc -o tmp/moc_logtext.cpp makemkvgui/src/logtext.h
mkdir -p tmp
/nix/store/6fpbxpz5s96drl8al7bj1nam5p1rhjxq-qtbase-5.15.19-dev/bin/moc -o tmp/moc_dirselectbox.cpp makemkvgui/src/dirselectbox.h
mkdir -p tmp
/nix/store/6fpbxpz5s96drl8al7bj1nam5p1rhjxq-qtbase-5.15.19-dev/bin/moc -o tmp/moc_aboutbox.cpp makemkvgui/src/aboutbox.h
mkdir -p tmp
mkdir -p tmp
/nix/store/6fpbxpz5s96drl8al7bj1nam5p1rhjxq-qtbase-5.15.19-dev/bin/moc -o tmp/moc_settingdlg.cpp makemkvgui/src/settingdlg.h
mkdir -p tmp
/nix/store/6fpbxpz5s96drl8al7bj1nam5p1rhjxq-qtbase-5.15.19-dev/bin/moc -o tmp/moc_backupdlg.cpp makemkvgui/src/backupdlg.h
/nix/store/6fpbxpz5s96drl8al7bj1nam5p1rhjxq-qtbase-5.15.19-dev/bin/moc -o tmp/moc_lineeditk.cpp makemkvgui/src/lineeditk.h
/nix/store/6fpbxpz5s96drl8al7bj1nam5p1rhjxq-qtbase-5.15.19-dev/bin/moc -o tmp/moc_dvdbox.cpp makemkvgui/src/dvdbox.h
mkdir -p tmp
/nix/store/6fpbxpz5s96drl8al7bj1nam5p1rhjxq-qtbase-5.15.19-dev/bin/moc -o tmp/moc_drivebox.cpp makemkvgui/src/drivebox.h
/nix/store/6fpbxpz5s96drl8al7bj1nam5p1rhjxq-qtbase-5.15.19-dev/bin/moc -o tmp/moc_toolbuttonp.cpp makemkvgui/src/toolbuttonp.h
mkdir -p out
/nix/store/6fpbxpz5s96drl8al7bj1nam5p1rhjxq-qtbase-5.15.19-dev/bin/moc -o tmp/moc_regbox.cpp makemkvgui/src/regbox.h
mkdir -p out
ld -m elf_x86_64 -r -b binary -z noexecstack -o tmp/image_data.o makemkvgui/bin/image_data.bin
g++ -std=c++11 -g -O2 -g -O2 -D_linux_ -Wno-deprecated-declarations  -D_REENTRANT -shared -Wl,-z,defs -oout/libmmbd.so.0.full -I./makemkvgui/inc -I./libmmbd/inc -I./libdriveio/inc \
-I./libmakemkv/inc -I./sstring/inc -I./libabi/inc makemkvgui/src/client.cpp makemkvgui/src/clt_pipe.cpp makemkvgui/src/clt_std.cpp makemkvgui/src/utf8.cpp makemkvgui/src/marshall.cpp libmmbd/src/marmmbd.cpp libmmbd/src/nstring.cpp libmmbd/src/mmbd.cpp libmmbd/src/mmconn.cpp libmmbd/src/mmbdipc.cpp libmmbd/src/aacs.cpp libmmbd/src/bdplus.cpp libmmbd/src/crypto_ossl.cpp libmmbd/src/aacslog.cpp makemkvgui/src/api_posix.cpp makemkvgui/src/api_linux.cpp makemkvgui/src/sem_posix.cpp makemkvgui/src/spawn_posix.cpp sstring/src/sstring.cpp \
libdriveio/src/srlist.cpp \
-fPIC -Xlinker -dy -Xlinker --version-script=libmmbd/src/libmmbd.vers \
-Xlinker -soname=libmmbd.so.0 -lc -lstdc++ -lrt -lpthread -lcrypto -ldl
mkdir -p out
gcc -g -O2 -D_linux_ -Wno-deprecated-declarations  -DMMCCXTR=1  -DHAVE_BUILDINFO_H -Itmp -D_GNU_SOURCE -oout/mmccextr.full mmccextr/ccextractor.c mmccextr/lib_ccx/activity.c mmccextr/lib_ccx/ccx_common_char_encoding.c mmccextr/lib_ccx/ccx_common_common.c mmccextr/lib_ccx/ccx_common_constants.c mmccextr/lib_ccx/ccx_common_option.c mmccextr/lib_ccx/ccx_common_timing.c mmccextr/lib_ccx/ccx_decoders_608.c mmccextr/lib_ccx/ccx_decoders_common.c mmccextr/lib_ccx/ccx_demuxer.c mmccextr/lib_ccx/ccx_encoders_common.c mmccextr/lib_ccx/ccx_encoders_helpers.c mmccextr/lib_ccx/ccx_encoders_srt.c mmccextr/lib_ccx/file_functions.c mmccextr/lib_ccx/general_loop.c mmccextr/lib_ccx/lib_ccx.c mmccextr/lib_ccx/output.c mmccextr/lib_ccx/params.c mmccextr/lib_ccx/params_dump.c mmccextr/lib_ccx/sequencing.c mmccextr/lib_ccx/utility.c -lc \
-ffunction-sections -Wl,--gc-sections -Wl,-z,defs
gcc -g -O2 -D_linux_ -Wno-deprecated-declarations  -I./mmgpl -I./mmgpl/dvdnav -I./mmgpl/dvdread -I./makemkvgui/inc -I./libmakemkv/inc \
-I./libdriveio/inc -I./libabi/inc  -D_GNU_SOURCE -Dstl=std -oout/mmgplsrv.full mmgpl/mmgpl.cpp mmgpl/dvdnavsrv.cpp mmgpl/dvdread.cpp mmgpl/navapi.cpp makemkvgui/src/clt_pipe.cpp mmgpl/dvdread/dvdreadsrc.cpp  mmgpl/dvdnav/dvdnavsrc.cpp mmgpl/dvdnav/vm/rand.cpp  makemkvgui/src/api_posix.cpp makemkvgui/src/api_linux.cpp -lc -lstdc++ \
-ffunction-sections -Wl,--gc-sections -Wl,-z,defs
mkdir -p out
g++ -std=c++11 -g -O2 -g -O2 -D_linux_ -Wno-deprecated-declarations -fPIC  -oout/makemkv.full -I./makemkvgui/inc -I./libmakemkv/inc -I./sstring/inc \
-I./libdriveio/inc -I./libabi/inc makemkvgui/src/aboutbox.cpp makemkvgui/src/client.cpp makemkvgui/src/clt_pipe.cpp makemkvgui/src/clt_shm.cpp makemkvgui/src/clt_std.cpp makemkvgui/src/utf8.cpp makemkvgui/src/dirselectbox.cpp makemkvgui/src/regbox.cpp makemkvgui/src/logic.cpp makemkvgui/src/logtext.cpp makemkvgui/src/main.cpp makemkvgui/src/mainwnd.cpp makemkvgui/src/marshall.cpp makemkvgui/src/progress.cpp makemkvgui/src/scsiinfo.cpp makemkvgui/src/settingdlg.cpp makemkvgui/src/uisync.cpp makemkvgui/src/viteminfo.cpp makemkvgui/src/margui.cpp makemkvgui/src/backupdlg.cpp makemkvgui/src/lstring.cpp makemkvgui/src/notify.cpp makemkvgui/src/image.cpp makemkvgui/src/abutton.cpp makemkvgui/src/lineeditk.cpp makemkvgui/src/dvdbox.cpp makemkvgui/src/drivebox.cpp makemkvgui/src/toolbuttonp.cpp makemkvgui/src/api_posix.cpp makemkvgui/src/api_linux.cpp makemkvgui/src/sem_posix.cpp makemkvgui/src/spawn_posix.cpp makemkvgui/src/logic_posix.cpp libabi/src/sys_linux.cpp makemkvgui/src/api_posix_shm.cpp makemkvgui/src/notify_linux.cpp makemkvgui/src/image_linux.cpp tmp/image_data.o tmp/moc_mainwnd.cpp tmp/moc_logtext.cpp tmp/moc_dirselectbox.cpp tmp/moc_aboutbox.cpp tmp/moc_settingdlg.cpp tmp/moc_backupdlg.cpp tmp/moc_lineeditk.cpp tmp/moc_dvdbox.cpp tmp/moc_drivebox.cpp tmp/moc_toolbuttonp.cpp tmp/moc_regbox.cpp \
sstring/src/sstring.cpp libdriveio/src/srlist.cpp \
-DHAVE_BUILDINFO_H -Itmp \
-DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_DBUS_LIB -DQT_CORE_LIB -I/nix/store/6fpbxpz5s96drl8al7bj1nam5p1rhjxq-qtbase-5.15.19-dev/include/QtWidgets -I/nix/store/6fpbxpz5s96drl8al7bj1nam5p1rhjxq-qtbase-5.15.19-dev/include -I/nix/store/6fpbxpz5s96drl8al7bj1nam5p1rhjxq-qtbase-5.15.19-dev/include/QtGui -I/nix/store/6fpbxpz5s96drl8al7bj1nam5p1rhjxq-qtbase-5.15.19-dev/include -I/nix/store/6fpbxpz5s96drl8al7bj1nam5p1rhjxq-qtbase-5.15.19-dev/include/QtDBus -I/nix/store/6fpbxpz5s96drl8al7bj1nam5p1rhjxq-qtbase-5.15.19-dev/include -I/nix/store/6fpbxpz5s96drl8al7bj1nam5p1rhjxq-qtbase-5.15.19-dev/include/QtCore -I/nix/store/6fpbxpz5s96drl8al7bj1nam5p1rhjxq-qtbase-5.15.19-dev/include -lc -lstdc++ \
-L/nix/store/pzc67mkwr2vdhxs92pkgv4syznq2s0xs-qtbase-5.15.19/lib -lQt5Widgets -lQt5Gui -lQt5DBus -lQt5Core -lpthread -lz -lrt
[01m[Klibffabi/src/ffabi.c:[m[K In function '[01m[Kset_codec_info_extended[m[K':
[01m[Klibffabi/src/ffabi.c:542:22:[m[K [01;31m[Kerror: [m[K'[01m[KAVCodec[m[K' has no member named '[01m[Kch_layouts[m[K'
  542 |     if (NULL != codec[01;31m[K->[m[Kch_layouts) {
      |                      [01;31m[K^~[m[K
[01m[Klibffabi/src/ffabi.c:543:26:[m[K [01;31m[Kerror: [m[K'[01m[KAVCodec[m[K' has no member named '[01m[Kch_layouts[m[K'
  543 |         while (0 != codec[01;31m[K->[m[Kch_layouts[count_ch_layouts_in].nb_channels)
      |                          [01;31m[K^~[m[K
[01m[Klibffabi/src/ffabi.c:561:45:[m[K [01;31m[Kerror: [m[K'[01m[KAVCodec[m[K' has no member named '[01m[Kch_layouts[m[K'
  561 |         if (AV_CHANNEL_ORDER_NATIVE != codec[01;31m[K->[m[Kch_layouts[i].order) continue;
      |                                             [01;31m[K^~[m[K
[01m[Klibffabi/src/ffabi.c:562:56:[m[K [01;31m[Kerror: [m[K'[01m[KAVCodec[m[K' has no member named '[01m[Kch_layouts[m[K'
  562 |         channel_layouts[count_ch_layouts_out++] = codec[01;31m[K->[m[Kch_layouts[i].u.mask;
      |                                                        [01;31m[K^~[m[K
[01m[Klibffabi/src/ffabi.c:[m[K In function '[01m[Kffm_audio_get_codec_information[m[K':
[01m[Klibffabi/src/ffabi.c:589:31:[m[K [01;31m[Kerror: [m[K'[01m[KAVCodec[m[K' has no member named '[01m[Ksupported_samplerates[m[K'
  589 |     info->sample_rates = codec[01;31m[K->[m[Ksupported_samplerates;
      |                               [01;31m[K^~[m[K
[01m[Klibffabi/src/ffabi.c:593:22:[m[K [01;31m[Kerror: [m[K'[01m[KAVCodec[m[K' has no member named '[01m[Kch_layouts[m[K'
  593 |     if (NULL == codec[01;31m[K->[m[Kch_layouts) {
      |                      [01;31m[K^~[m[K
[01m[Klibffabi/src/ffabi.c:612:14:[m[K [01;31m[Kerror: [m[K'[01m[KAVCodec[m[K' has no member named '[01m[Ksample_fmts[m[K'
  612 |     if (codec[01;31m[K->[m[Ksample_fmts) {
      |              [01;31m[K^~[m[K
[01m[Klibffabi/src/ffabi.c:614:22:[m[K [01;31m[Kerror: [m[K'[01m[KAVCodec[m[K' has no member named '[01m[Ksample_fmts[m[K'
  614 |             if (codec[01;31m[K->[m[Ksample_fmts[i]==AV_SAMPLE_FMT_NONE)
      |                      [01;31m[K^~[m[K
[01m[Klibffabi/src/ffabi.c:616:77:[m[K [01;31m[Kerror: [m[K'[01m[KAVCodec[m[K' has no member named '[01m[Ksample_fmts[m[K'
  616 |             info->sample_formats[i]=(uint8_t)back_translate_sample_fmt(codec[01;31m[K->[m[Ksample_fmts[i]);
      |                                                                             [01;31m[K^~[m[K
make: *** [Makefile:83: tmp/libffabi/src/ffabi.c.o] Error 1
make: *** Waiting for unfinished jobs....
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.42, NixOS, 26.11 (Zokor), 26.11.20260805.b7c2ada`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.34.8`
 - channels(lunik1): `""`
 - nixpkgs: `/nix/store/1dffznc7fgw6xnzssy1h4waxz63i11qa-source`

### Notify maintainers

@jchv 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/552429
