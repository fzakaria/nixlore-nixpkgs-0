From: "preArcMed821" <preArcMed821@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bluetui: Missing dbus runtime dependency
Date: Tue, 31 Mar 2026 19:58:57 +0000
Message-ID: <505434.c4165111959@nixpkgs.nixlore.dev>
In-Reply-To: <505434@nixpkgs.nixlore.dev>
References: <505434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505434#issuecomment-4165111959
X-GitHub-Login: preArcMed821
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Interesting, I cannot reproduce:
> 
> ```
> $ nix build github:nixos/nixpkgs/nixpkgs-unstable#bluetui                                                                                                                                                                    
> [ble: elapsed 36.163s (CPU 66.2%)] nix build github:nixos/nixpkgs/nixpkgs-unstable#bluetui
> $ ldd result/bin/bluetui                                                                                                                                                                                                     
> 	linux-vdso.so.1 (0x00007f9661ed7000)
> 	libgcc_s.so.1 => /nix/store/ab3753m6i7isgvzphlar0a8xb84gl96i-gcc-15.2.0-lib/lib/libgcc_s.so.1 (0x00007f9661ea4000)
> 	libm.so.6 => /nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib/libm.so.6 (0x00007f9661dac000)
> 	libc.so.6 => /nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib/libc.so.6 (0x00007f9661600000)
> 	/nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib/ld-linux-x86-64.so.2 => /nix/store/wqfs0wh0wp6vdcbbck3wzk5v15qy17m7-glibc-2.40-66/lib64/ld-linux-x86-64.so.2 (0x00007f9661ed9000)
> ```

I get the same! Not sure why the version in my main nix store is not working
