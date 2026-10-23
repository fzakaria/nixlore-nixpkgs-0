From: "Tygo-van-den-Hurk" <Tygo-van-den-Hurk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: patchelf failures caused by 0.19.2
Date: Fri, 23 Oct 2026 15:47:17 +0000
Message-ID: <577387.c6368834921@nixpkgs.nixlore.dev>
In-Reply-To: <577387@nixpkgs.nixlore.dev>
References: <577387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/577387#issuecomment-6368834921
X-GitHub-Login: Tygo-van-den-Hurk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if its helpful to mention or just noise but I found (some) executables from the `gcc-arm-embedded` package stopped working because of this exact issue.

full list of them

- arm-none-eabi-addr2line
- arm-none-eabi-ar
- arm-none-eabi-as
- arm-none-eabi-c++
- arm-none-eabi-c++filt
- arm-none-eabi-cpp
- arm-none-eabi-g++
- arm-none-eabi-gcc
- arm-none-eabi-gcc-15.3.1
- arm-none-eabi-gcc-ar
- arm-none-eabi-gcc-nm
- arm-none-eabi-gcc-ranlib
- arm-none-eabi-gcov
- arm-none-eabi-gcov-dump
- arm-none-eabi-gcov-tool
- arm-none-eabi-gdb
- arm-none-eabi-gdb-add-index
- arm-none-eabi-gfortran
- arm-none-eabi-gprof
- arm-none-eabi-ld
- arm-none-eabi-ld.bfd
- arm-none-eabi-lto-dump
- arm-none-eabi-nm
- arm-none-eabi-objcopy
- arm-none-eabi-objdump
- arm-none-eabi-ranlib
- arm-none-eabi-readelf
- arm-none-eabi-size
- arm-none-eabi-strings
- arm-none-eabi-strip
