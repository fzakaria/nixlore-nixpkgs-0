From: "sudoforge" <sudoforge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd/initrd: warning for satisfying dependencies
Date: Sun, 29 Mar 2026 18:22:07 +0000
Message-ID: <463894.c4150781515@nixpkgs.nixlore.dev>
In-Reply-To: <463894@nixpkgs.nixlore.dev>
References: <463894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463894#issuecomment-4150781515
X-GitHub-Login: sudoforge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i get these exact warnings as well in a new configuration that i'm building, which also has `boot.initrd.systemd.enable = true`, although i have not performed further debugging.

```
Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib/libnss_files.so.2"
Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/phd1389d9j0p8f9fhyg4qsvixq2h7jxs-kbd-2.9.0/bin/setfont"
Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/phd1389d9j0p8f9fhyg4qsvixq2h7jxs-kbd-2.9.0/bin/loadkeys"
Warning: Couldn't satisfy dependency ld-linux-x86-64.so.2 for "/nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib/libc.so.6"
Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib/libdl.so.2"
Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib/libm.so.6"
Warning: Couldn't satisfy dependency ld-linux-x86-64.so.2 for "/nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib/libm.so.6"
Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib/libpthread.so.0"
Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/phd1389d9j0p8f9fhyg4qsvixq2h7jxs-kbd-2.9.0/lib/libkbdfile.so.1.0.0"
Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/phd1389d9j0p8f9fhyg4qsvixq2h7jxs-kbd-2.9.0/lib/libkeymap.so.1.0.0"
Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/hbnbbbx1n96v1waiiaid9fmg4li4i1kp-gcc-15.2.0-libgcc/lib/libgcc_s.so.1"
Warning: Couldn't satisfy dependency ld-linux-x86-64.so.2 for "/nix/store/hbnbbbx1n96v1waiiaid9fmg4li4i1kp-gcc-15.2.0-libgcc/lib/libgcc_s.so.1"
Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/1ga782ml07vy0h503ac4cin0h8d7q6yh-libidn2-2.3.8/lib/libidn2.so.0.4.0"
Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib/libresolv.so.2"
Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/p7jg95rzvfalb95k3mskk0jqxc9d724n-libunistring-1.4.1/lib/libunistring.so.5.2.1"
```
