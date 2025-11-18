From: "linuxmobile" <linuxmobile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangowc: init at 0.10.5
Date: Tue, 18 Nov 2025 00:20:11 +0000
Message-ID: <446756.c3544444046@nixpkgs.nixlore.dev>
In-Reply-To: <446756@nixpkgs.nixlore.dev>
References: <446756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446756#issuecomment-3544444046
X-GitHub-Login: linuxmobile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hustlerone the package with `enableXwayland = false` doesn't build.

error: builder for '/nix/store/bc82d0jsrzmwfab2ck33h4mnpax2rv5x-mangowc-0.10.5.drv' failed with exit code 1;
       last 25 log lines:
       > Version: 1.9.1
       > Source dir: /build/source
       > Build dir: /build/source/build
       > Build type: native build
       > Project name: mango
       > Project version: 0.10.5
       > C compiler for the host machine: gcc (gcc 14.3.0 "gcc (GCC) 14.3.0")
       > C linker for the host machine: gcc ld.bfd 2.44
       > C++ compiler for the host machine: g++ (gcc 14.3.0 "g++ (GCC) 14.3.0")
       > C++ linker for the host machine: g++ ld.bfd 2.44
       > Host machine cpu family: x86_64
       > Host machine cpu: x86_64
       > Program wayland-scanner found: YES (/nix/store/kxkms3587hyran5cpcx505i4fv1vlmra-wayland-scanner-1.24.0-bin/bin/wayland-scanner)
       > Found pkg-config: YES (/nix/store/jdphp8w273n02mxi9gdpdyy0qqsha70r-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
       > Run-time dependency wayland-protocols found: YES 1.45
       > protocols/meson.build:3: WARNING: Project does not target a minimum version but uses feature deprecated since '0.56.0': dependency.get_pkgconfig_variable. use dependency.get_variable(pkgconfig : ...) instead
       > Library m found: YES
       > Run-time dependency xcb found: YES 1.17.0
       > Did not find CMake 'cmake'
       > Found CMake: NO
       > Run-time dependency xcb-icccm found: NO (tried pkgconfig)
       >
       > meson.build:34:8: ERROR: Dependency "xcb-icccm" not found, tried pkgconfig
       >
       > A full log can be found at /build/source/build/meson-logs/meson-log.txt
       For full logs, run 'nix log /nix/store/bc82d0jsrzmwfab2ck33h4mnpax2rv5x-mangowc-0.10.5.drv'.
