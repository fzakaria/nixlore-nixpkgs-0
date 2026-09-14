From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: 3.2.0 -> 3.2.1
Date: Mon, 14 Sep 2026 21:09:57 +0000
Message-ID: <563303.c5670850430@nixpkgs.nixlore.dev>
In-Reply-To: <563303@nixpkgs.nixlore.dev>
References: <563303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563303#issuecomment-5670850430
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iedame failure seems unrelated to this PR:
```

  error: Cannot build '/nix/store/f3qmxwsicg7fdzvx8zz0pbqfsyy3szzm-xeve-0.7.0.drv'.
         Reason: builder failed with exit code 2.
         Output paths:
           /nix/store/58m4ip4xcgdis38qbykaa15mpqn9qnkn-xeve-0.7.0-dev
           /nix/store/67rzmnjjanc6dk3zs0zlnc0ni91y6bb9-xeve-0.7.0
           /nix/store/i90b9ds5fhxrjvplx5yyps9vfm3nd78b-xeve-0.7.0-lib
         Last 25 log lines:
         > [ 89%] Building C object src_main/CMakeFiles/xeve.dir/xevem_tbl.c.o
         > [ 90%] Building C object src_main/CMakeFiles/xeve.dir/xevem_tq.c.o
         > [ 91%] Building C object src_main/CMakeFiles/xeve.dir/xevem_util.c.o
         > [ 92%] Linking C shared library ../lib/libxeve.so
         > [ 92%] Built target xeve_dynamic
         > [ 93%] Building C object src_main/CMakeFiles/xeve.dir/__/src_base/neon/xeve_itdq_neon.c.o
         > [ 94%] Building C object src_main/CMakeFiles/xeve.dir/__/src_base/neon/xeve_mc_neon.c.o
         > [ 95%] Building C object src_main/CMakeFiles/xeve.dir/__/src_base/neon/xeve_sad_neon.c.o
         > [ 96%] Building C object src_main/CMakeFiles/xeve.dir/__/src_base/neon/xeve_tq_neon.c.o
         > [ 97%] Linking C static library libxeve.a
         > [ 97%] Built target xeve
         > [ 98%] Building C object app/CMakeFiles/xeve_app.dir/xeve_app.c.o
         > [100%] Linking C executable ../bin/xeve_app
         > /nix/store/havg05vfa2g9ksbcsnk0hx9z1mlgfbhi-binutils-2.46/bin/ld.bfd: cannot find -lm: No such file or directory
         > /nix/store/havg05vfa2g9ksbcsnk0hx9z1mlgfbhi-binutils-2.46/bin/ld.bfd: have you installed the static version of the m library ?
         > /nix/store/havg05vfa2g9ksbcsnk0hx9z1mlgfbhi-binutils-2.46/bin/ld.bfd: cannot find -lm: No such file or directory
         > /nix/store/havg05vfa2g9ksbcsnk0hx9z1mlgfbhi-binutils-2.46/bin/ld.bfd: have you installed the static version of the m library ?
         > /nix/store/havg05vfa2g9ksbcsnk0hx9z1mlgfbhi-binutils-2.46/bin/ld.bfd: cannot find -lpthread: No such file or directory
         > /nix/store/havg05vfa2g9ksbcsnk0hx9z1mlgfbhi-binutils-2.46/bin/ld.bfd: have you installed the static version of the pthread library ?
         > /nix/store/havg05vfa2g9ksbcsnk0hx9z1mlgfbhi-binutils-2.46/bin/ld.bfd: cannot find -lc: No such file or directory
         > /nix/store/havg05vfa2g9ksbcsnk0hx9z1mlgfbhi-binutils-2.46/bin/ld.bfd: have you installed the static version of the c library ?
         > collect2: error: ld returned 1 exit status
         > make[2]: *** [app/CMakeFiles/xeve_app.dir/build.make:102: bin/xeve_app] Error 1
         > make[1]: *** [CMakeFiles/Makefile2:229: app/CMakeFiles/xeve_app.dir/all] Error 2
         > make: *** [Makefile:156: all] Error 2
         For full logs, run:
           nix log /nix/store/f3qmxwsicg7fdzvx8zz0pbqfsyy3szzm-xeve-0.7.0.drv
  error: Cannot build '/nix/store/6lz0w5ri45fjl5gwwi7dpzpj3ggjfn6p-jellyfin-ffmpeg-8.1.2-4.drv'.
         Reason: 2 dependencies failed.
         Output paths:
           /nix/store/5d0djd1309nkdssmnni6c3sn1h08hjyw-jellyfin-ffmpeg-8.1.2-4-bin
           /nix/store/jblfzg7kxr87xqh02ickrqqz4c5m2wjd-jellyfin-ffmpeg-8.1.2-4
           /nix/store/mhswpyfc0385n5dg43lp187lan037w29-jellyfin-ffmpeg-8.1.2-4-doc
           /nix/store/nh5ipr2cmixkdmvd00scwxclzr68sph0-jellyfin-ffmpeg-8.1.2-4-lib
           /nix/store/q9wjvg5wfkjih54i2q34i8lc9a15j3zh-jellyfin-ffmpeg-8.1.2-4-dev
           /nix/store/s8vm1nn0qnlyrasv6gkr7mn9h8mz6l22-jellyfin-ffmpeg-8.1.2-4-man
           /nix/store/v4l5hzkfl88j6csdqa6cd2saar4rmdzx-jellyfin-ffmpeg-8.1.2-4-data
  error: Cannot build '/nix/store/6g6nph1n9v3j1j7n5hwbvisfy6vjg88c-immich-3.2.1.drv'.
         Reason: 1 dependency failed.
         Output paths:
           /nix/store/4svxgir144nz3faiis9mgi85i6kfi64p-immich-3.2.1
```
