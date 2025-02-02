From: "Tombert" <Tombert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: uae: compilation error
Date: Sun, 02 Feb 2025 05:19:50 +0000
Message-ID: <378733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378733
X-GitHub-Login: Tombert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

0.8.29

### Describe the bug

When trying to install the Amiga emulator `uae`, it results in a compilation error. I cannot install uae as a result of that. 

### Steps to reproduce

Just run `nix-shell -p uae`. 

### Expected behaviour

Package should install and give me access to the uae executable. 

### Screenshots

_No response_

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/ylky87c4jdvvql9r5mllzlfyhqs36q48-uae-0.8.29.tar.bz2
source root is uae-0.8.29
setting SOURCE_DATE_EPOCH to timestamp 1228007907 of file "uae-0.8.29/src/xwin.c"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Updating Autotools / GNU config script to a newer upstream version: ./config.sub
Updating Autotools / GNU config script to a newer upstream version: ./config.guess
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/4fvc5fm8bszmkydng1ivrvr5cbvr1g60-bash-5.2p37/bin/sh"
configure flags: --prefix=/nix/store/a8i60y4nsjp9hvn0aw73hcj9fqvmv036-uae-0.8.29 --with-sdl --with-sdl-sound --with-sdl-gfx --with-alsa
checking for gcc... gcc
checking for C compiler default output file name... a.out
checking whether the C compiler works... yes
checking whether we are cross compiling... no
checking for suffix of executables... 
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether gcc accepts -g... yes
checking for gcc option to accept ISO C89... none needed
checking how to run the C preprocessor... gcc -E
checking for a BSD-compatible install... /nix/store/pw26z7msfmv291jq1qpp8bbaprs5hkfk-coreutils-9.5/bin/install -c
checking whether make sets $(MAKE)... yes
checking for makedepend... not-found
checking for file... /nix/store/qh8jxbp98py266w8555hx4y9qpxfrfz0-file-5.46/bin/file
checking for wrc... not-found
checking for rcl... not-found
checking for sdl-config... /nix/store/5fbhlg6k0vwd9j9qyk7snjnaaf7v7xb9-SDL-1.2.15-dev/bin/sdl-config
checking for grep that handles long lines and -e... /nix/store/01dri6m7g4bx0kkd39pkgfpzpj3i7y86-gnugrep-3.11/bin/grep
checking for egrep... /nix/store/01dri6m7g4bx0kkd39pkgfpzpj3i7y86-gnugrep-3.11/bin/grep -E
checking for AIX... no
checking for library containing strerror... none required
checking for Watcom C... no
checking build system type... x86_64-pc-linux-gnu
checking host system type... x86_64-pc-linux-gnu
checking for main in -lMedia_s... no
checking for main in -lNeXT_s... no
checking for cos in -lmoto... no
checking for OpenLibrary in -lamiga... no
checking for vga_setmode in -lvga... no
checking for waveOutGetNumDevs in -lmme... no
checking for waddch in -lncurses... no
checking for sem_init in -lposix4... no
checking for sem_init in -lrt... yes
checking for alOpenPort in -laudio... no
checking for snd_pcm_open in -lasound... yes
checking for X... libraries , headers 
checking for gethostbyname... yes
checking for connect... yes
checking for remove... yes
checking for shmat... yes
checking for IceConnectionNumber in -lICE... yes
checking for dirent.h that defines DIR... yes
checking for library containing opendir... none required
checking for ANSI C header files... yes
checking for sys/types.h... yes
checking for sys/stat.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for memory.h... yes
checking for strings.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for unistd.h... yes
checking for unistd.h... (cached) yes
checking fcntl.h usability... yes
checking fcntl.h presence... yes
checking for fcntl.h... yes
checking sys/time.h usability... yes
checking sys/time.h presence... yes
checking for sys/time.h... yes
checking for sys/types.h... (cached) yes
checking utime.h usability... yes
checking utime.h presence... yes
checking for utime.h... yes
checking for string.h... (cached) yes
checking for strings.h... (cached) yes
checking values.h usability... yes
checking values.h presence... yes
checking for values.h... yes
checking ncurses.h usability... no
checking ncurses.h presence... no
checking for ncurses.h... no
checking curses.h usability... no
checking curses.h presence... no
checking for curses.h... no
checking sys/soundcard.h usability... yes
checking sys/soundcard.h presence... yes
checking for sys/soundcard.h... yes
checking machine/soundcard.h usability... no
checking machine/soundcard.h presence... no
checking for machine/soundcard.h... no
checking sun/audioio.h usability... no
checking sun/audioio.h presence... no
checking for sun/audioio.h... no
checking sys/audioio.h usability... no
checking sys/audioio.h presence... no
checking for sys/audioio.h... no
checking getopt.h usability... yes
checking getopt.h presence... yes
checking for getopt.h... yes
checking features.h usability... yes
checking features.h presence... yes
checking for features.h... yes
checking sys/termios.h usability... yes
checking sys/termios.h presence... yes
checking for sys/termios.h... yes
checking posix_opt.h usability... no
checking posix_opt.h presence... no
checking for posix_opt.h... no
checking sys/ioctl.h usability... yes
checking sys/ioctl.h presence... yes
checking for sys/ioctl.h... yes
checking sys/ipc.h usability... yes
checking sys/ipc.h presence... yes
checking for sys/ipc.h... yes
checking sys/shm.h usability... yes
checking sys/shm.h presence... yes
checking for sys/shm.h... yes
checking for sys/stat.h... (cached) yes
checking sys/utime.h usability... no
checking sys/utime.h presence... no
checking for sys/utime.h... no
checking windows.h usability... no
checking windows.h presence... no
checking for windows.h... no
checking ddraw.h usability... no
checking ddraw.h presence... no
checking for ddraw.h... no
checking be_math.h usability... no
checking be_math.h presence... no
checking for be_math.h... no
checking machine/joystick.h usability... no
checking machine/joystick.h presence... no
checking for machine/joystick.h... no
checking devices/ahi.h usability... no
checking devices/ahi.h presence... no
checking for devices/ahi.h... no
checking libraries/cybergraphics.h usability... no
checking libraries/cybergraphics.h presence... no
checking for libraries/cybergraphics.h... no
checking cybergraphx/cybergraphics.h usability... no
checking cybergraphx/cybergraphics.h presence... no
checking for cybergraphx/cybergraphics.h... no
checking for char... yes
checking size of char... 1
checking for short... yes
checking size of short... 2
checking for int... yes
checking size of int... 4
checking for long... yes
checking size of long... 8
checking for void *... yes
checking size of void *... 8
checking for long long... yes
checking size of long long... 8
checking for __int64... no
checking size of __int64... 0
checking for an ANSI C-conforming const... yes
checking for inline... inline
checking for mode_t... yes
checking for off_t... yes
checking for pid_t... yes
checking for struct stat.st_blocks... yes
checking whether time.h and sys/time.h may both be included... yes
checking whether struct tm is in sys/time.h or time.h... time.h
checking whether gcc needs -traditional... no
checking for working memcmp... yes
checking return type of signal handlers... void
checking for utime.h... (cached) yes
checking whether utime accepts a null argument... yes
checking for getcwd... yes
checking for getopt... yes
checking for strdup... yes
checking for gettimeofday... yes
checking for sigaction... yes
checking for mkdir... yes
checking for rmdir... yes
checking for select... yes
checking for strerror... yes
checking for strstr... yes
checking for isnan... yes
checking for isinf... yes
checking for setitimer... yes
checking for tcgetattr... yes
checking for cfmakeraw... yes
checking for readdir_r... yes
checking for vprintf... yes
checking for vsprintf... yes
checking for vfprintf... yes
checking for fcntl.h... (cached) yes
checking sys/param.h usability... yes
checking sys/param.h presence... yes
checking for sys/param.h... yes
checking sys/statfs.h usability... yes
checking sys/statfs.h presence... yes
checking for sys/statfs.h... yes
checking sys/fstyp.h usability... no
checking sys/fstyp.h presence... no
checking for sys/fstyp.h... no
checking mnttab.h usability... no
checking mnttab.h presence... no
checking for mnttab.h... no
checking mntent.h usability... yes
checking mntent.h presence... yes
checking for mntent.h... yes
checking sys/statvfs.h usability... yes
checking sys/statvfs.h presence... yes
checking for sys/statvfs.h... yes
checking sys/vfs.h usability... yes
checking sys/vfs.h presence... yes
checking for sys/vfs.h... yes
checking sys/mount.h usability... yes
checking sys/mount.h presence... yes
checking for sys/mount.h... yes
checking sys/filsys.h usability... no
checking sys/filsys.h presence... no
checking for sys/filsys.h... no
checking sys/fs_types.h usability... no
checking sys/fs_types.h presence... no
checking for sys/fs_types.h... no
checking sys/fs/s5param.h usability... no
checking sys/fs/s5param.h presence... no
checking for sys/fs/s5param.h... no
checking for bcopy... yes
checking for endgrent... yes
checking for endpwent... yes
checking for fchdir... yes
checking for ftime... yes
checking for ftruncate... yes
checking for getcwd... (cached) yes
checking for getmntinfo... no
checking for gettimeofday... (cached) yes
checking for isascii... yes
checking for lchown... yes
checking for listmntent... no
checking for memcpy... yes
checking for mkfifo... yes
checking for strchr... yes
checking for strerror... (cached) yes
checking for strrchr... yes
checking for library containing getmntent... none required
checking for listmntent of Cray/Unicos-9... no
checking for one-argument getmntent function... yes
configure: checking how to get filesystem space usage...
checking statvfs function (SVR4)... yes
checking for ftruncate... (cached) yes
checking for statfs that truncates block counts... no
configure: checking for AFS...
checking for pthread library... yes
checking for DirectX... no
checking whether sys/soundcard.h or machine/soundcard.h works... yes
creating cache ./config.cache
checking for gcc... gcc
checking whether the C compiler (gcc  -lm -L.) works... no
configure: error: installation or configuration problem: C compiler cannot create executables.
Multiple sound backends selected; disabling SDL sound.
checking for pkg-config... /nix/store/q5h7fl6q9rza6q300nnpmf5fgg6c73a6-pkg-config-wrapper-0.29.2/bin/pkg-config
checking for GTK+ - version >= 2.4.0... yes (version 2.24.33)
checking whether the X11 MIT-SHM extension can be compiled in... no
checking which target to use... SDL
Using gtk+ GUI.
checking host cpu support... amd64
checking for GCC 2.7 or higher... yes
checking whether assembler symbols need an underscore... no
checking which sound system to use... ALSA
Threads are needed for this configuration; enabling thread support.
configure: creating ./config.status
config.status: creating src/Makefile
config.status: creating Makefile
config.status: creating src/sysconfig.h
config.status: linking ./src/od-generic to src/osdep
config.status: linking ./src/sd-alsa to src/sounddep
config.status: linking ./src/td-sdl to src/threaddep
config.status: linking ./src/md-amd64-gcc to src/machdep
config.status: linking ./src/gui-gtk/gtkui.c to src/guidep/gtkui.c
config.status: linking ./src/gui-gtk/util.c to src/guidep/util.c


Configuration was successful!

Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/4fvc5fm8bszmkydng1ivrvr5cbvr1g60-bash-5.2p37/bin/bash
cd src && make
make[1]: Entering directory '/build/uae-0.8.29/src'
gcc -I. -I../src/include/ -c  -O2 -fomit-frame-pointer  -Wall -Wno-unused -Wno-format -W -Wmissing-prototypes -Wstrict-prototypes   -I/nix/store/5fbhlg6k0vwd9j9qyk7snjnaaf7v7xb9-SDL-1.2.15-dev/include/SDL -I/nix/store/5fbhlg6k0vwd9j9qyk7snjnaaf7v7xb9-SDL-1.2.15-dev/include/SDL -I/nix/store/5fbhlg6k0vwd9j9qyk7snjnaaf7v7xb9-SDL-1.2.15-dev/include/SDL -D_GNU_SOURCE=1 -D_REENTRANT -DUSE_SDL -DUSING_GTK_GUI -I/build/uae-0.8.29/src/gui-gtk -DREGPARAM= -DUSE_ZFILE -DSUPPORT_THREADS -D_REENTRANT -D__inline__=inline -DSYSTEM_ROMDIR=\"/nix/store/a8i60y4nsjp9hvn0aw73hcj9fqvmv036-uae-0.8.29/share/uae/roms\" -DSYSTEM_CFGDIR=\"/nix/store/a8i60y4nsjp9hvn0aw73hcj9fqvmv036-uae-0.8.29/share/uae/configs\" -I/nix/store/y89qalj1zm301ija63xld97bw71zdbpi-gtk+-2.24.33-dev/include/gtk-2.0 -I/nix/store/1x0afd1wkdsjxvqgggdivvdi9hsgqc8p-gtk+-2.24.33/lib/gtk-2.0/include -I/nix/store/mlrsq8qld7n4w4kszsvdqjr16zyz5qyq-at-spi2-core-2.54.0-dev/include/atk-1.0 -I/nix/store/jbhdy65rbla5zrkh5rmrsqnrbb5rczzr-glib-2.82.4-dev/include -I/nix/store/jbhdy65rbla5zrkh5rmrsqnrbb5rczzr-glib-2.82.4-dev/include/glib-2.0 -I/nix/store/qap69prdblhm5k4zkrqjk42zifyig2pb-glib-2.82.4/lib/glib-2.0/include -I/nix/store/3aa3sws2gxg0jhhchdl2gn0kylxwl4wb-cairo-1.18.2-dev/include/cairo -I/nix/store/wy1fws8r7m3j9ivn8ha7vhyh9a40k1sa-freetype-2.13.3-dev/include/freetype2 -I/nix/store/wy1fws8r7m3j9ivn8ha7vhyh9a40k1sa-freetype-2.13.3-dev/include -I/nix/store/18vbfn81dywpj9l62j4hkswcjyzd9vvd-fontconfig-2.15.0-dev/include -I/nix/store/wy1fws8r7m3j9ivn8ha7vhyh9a40k1sa-freetype-2.13.3-dev/include/freetype2 -I/nix/store/9sha10y5190i1lfqbc5n611h4xd850ac-gdk-pixbuf-2.42.12-dev/include/gdk-pixbuf-2.0 -I/nix/store/b7hjjr6335dxgafc0r70qaqlldw7nflj-pango-1.55.5-dev/include/pango-1.0 -I/nix/store/vfbwnc5h21hhv2dac5cavh4wzidxklsi-harfbuzz-10.1.0-dev/include/harfbuzz -DSHM_SUPPORT_LINKS=0   main.c -o main.o
In file included from [01m[Kmain.c:14[m[K:
[01m[Kthreaddep/thread.h:[m[K In function '[01m[Kuae_start_thread[m[K':
[01m[Kthreaddep/thread.h:32:33:[m[K [01;35m[Kwarning: [m[Kcast between incompatible function types from '[01m[Kvoid * (*)(void *)[m[K' to '[01m[Kint (*)(void *)[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wcast-function-type-Wcast-function-type]8;;[m[K]
   32 |     *thread = SDL_CreateThread ([01;35m[K([m[Kint (*)(void *))f, arg);
      |                                 [01;35m[K^[m[K
In file included from [01m[K../src/include/memory.h:28[m[K,
                 from [01m[Kmain.c:20[m[K:
[01m[K./machdep/maccess.h:[m[K In function '[01m[Kuae24_convert[m[K':
[01m[K./machdep/maccess.h:167:13:[m[K [01;35m[Kwarning: [m[Kdereferencing type-punned pointer will break strict-aliasing rules [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-strict-aliasing-Wstrict-aliasing]8;;[m[K]
  167 |     return *[01;35m[K(uae_u24 *)&v[m[K;
      |             [01;35m[K^~~~~~~~~~~~~[m[K
[01m[Kmain.c:[m[K In function '[01m[Kparse_cmdline[m[K':
[01m[Kmain.c:476:67:[m[K [01;35m[Kwarning: [m[Kpassing argument 3 of '[01m[Kparse_cmdline_option[m[K' discards '[01m[Kconst[m[K' qualifier from pointer target type [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdiscarded-qualifiers-Wdiscarded-qualifiers]8;;[m[K]
  476 |                 if (parse_cmdline_option (&currprefs, argv[i][1], [01;35m[Karg[m[K) && extra_arg)
      |                                                                   [01;35m[K^~~[m[K
In file included from [01m[Kmain.c:13[m[K:
[01m[K../src/include/options.h:198:60:[m[K [01;36m[Knote: [m[Kexpected '[01m[Kchar *[m[K' but argument is of type '[01m[Kconst char *[m[K'
  198 | extern int parse_cmdline_option (struct uae_prefs *, char, [01;36m[Kchar *[m[K);
      |                                                            [01;36m[K^~~~~~[m[K
[01m[Kmain.c:[m[K In function '[01m[Kreal_main[m[K':
[01m[Kmain.c:661:9:[m[K [01;31m[Kerror: [m[Kimplicit declaration of function '[01m[Kreset_drawing[m[K' [[01;31m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration]8;;[m[K]
  661 |         [01;31m[Kreset_drawing[m[K ();
      |         [01;31m[K^~~~~~~~~~~~~[m[K
make[1]: *** [Makefile:143: main.o] Error 1
make[1]: Leaving directory '/build/uae-0.8.29/src'
make: *** [Makefile:23: all] Error 2
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.0, NixOS, 25.05 (Warbler), 25.05.20250201.3a22805`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/hjb1rqv2mfs5ny47amj2gsc8xk05x5g6-source`



### Notify maintainers


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)
@svanderburg 

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/378733
