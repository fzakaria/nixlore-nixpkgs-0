From: "hakan-demirli" <hakan-demirli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surfer: 0.3.0 -> 0.4.0
Date: Thu, 06 Nov 2025 22:38:51 +0000
Message-ID: <459281.c3499680715@nixpkgs.nixlore.dev>
In-Reply-To: <459281@nixpkgs.nixlore.dev>
References: <459281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459281#issuecomment-3499680715
X-GitHub-Login: hakan-demirli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got build failure:
```nix-build -E 'with import <nixpkgs> {}; callPackage ./package.nix {}'```
  Summary Text
```bash

shrinking /nix/store/ya1f5q8cvwdhk3f4pakz614bbh6jkrd4-surfer-0.4.0/lib/liblibsurfer.so
checking for references to /build/ in /nix/store/ya1f5q8cvwdhk3f4pakz614bbh6jkrd4-surfer-0.4.0...
patching script interpreter paths in /nix/store/ya1f5q8cvwdhk3f4pakz614bbh6jkrd4-surfer-0.4.0
stripping (with command strip and flags -S -p) in  /nix/store/ya1f5q8cvwdhk3f4pakz614bbh6jkrd4-surfer-0.4.0/lib /nix/store/ya1f5q8cvwdhk3f4pakz614bbh6jkrd4-surfer-0.4.0/bin
automatically fixing dependencies for ELF files
{'add_existing': True,
 'append_rpaths': [],
 'extra_args': [],
 'ignore_missing': [],
 'keep_libc': False,
 'libs': [PosixPath('/nix/store/cz9k6nhxjppa1kmyf5npd0g8l89xzilw-openssl-3.5.2-dev/lib'),
          PosixPath('/nix/store/3kasb92ri5cmp7gwxgj8jgk87pr83y7p-openssl-3.5.2-bin/lib'),
          PosixPath('/nix/store/0837wpkjb27cr70bi3pc4g2rw5v9r63l-openssl-3.5.2/lib'),
          PosixPath('/nix/store/xp989kyfg52803fmkzbz5py35jphcpgd-gcc-14.3.0-lib/lib')],
 'paths': [PosixPath('/nix/store/ya1f5q8cvwdhk3f4pakz614bbh6jkrd4-surfer-0.4.0')],
 'recursive': True,
 'runtime_dependencies': [PosixPath('/nix/store/7gr1mq9q40xcxirsawn34kzxj8kmgcl6-wayland-1.24.0/lib'),
                          PosixPath('/nix/store/klv07fh03501djj4q146z6pl7ywc550w-libxkbcommon-1.11.0/lib'),
                          PosixPath('/nix/store/mgppy9n5qcj0i8g5n4zk0a2mdvnhgcf7-libglvnd-1.7.0/lib'),
                          PosixPath('/nix/store/nhn2bjwsbjgj5m0qd0py9fzz13q7yjzz-libx11-1.8.12/lib'),
                          PosixPath('/nix/store/ksk6xsnj5i79xfdi2m677gvnhaqs3hp9-libxcursor-1.2.3/lib'),
                          PosixPath('/nix/store/6nk1smsrxzsjcppwljylwa9swfiavfy1-libXi-1.8.2/lib')]}
setting interpreter of /nix/store/ya1f5q8cvwdhk3f4pakz614bbh6jkrd4-surfer-0.4.0/bin/surver
searching for dependencies of /nix/store/ya1f5q8cvwdhk3f4pakz614bbh6jkrd4-surfer-0.4.0/bin/surver
    libgcc_s.so.1 -> found: /nix/store/8b9srwwmrwmh1yl613cwwj7gydl87br6-gcc-14.3.0-libgcc/lib
setting RPATH to: /nix/store/7gr1mq9q40xcxirsawn34kzxj8kmgcl6-wayland-1.24.0/lib:/nix/store/klv07fh03501djj4q146z6pl7ywc550w-libxkbcommon-1.11.0/lib:/nix/store/mgppy9n5qcj0i8g5n4zk0a2mdvnhgcf7-libglvnd-1.7.0/lib:/nix/store/nhn2bjwsbjgj5m0qd0py9fzz13q7yjzz-libx11-1.8.12/lib:/nix/store/ksk6xsnj5i79xfdi2m677gvnhaqs3hp9-libxcursor-1.2.3/lib:/nix/store/6nk1smsrxzsjcppwljylwa9swfiavfy1-libXi-1.8.2/lib:/nix/store/8b9srwwmrwmh1yl613cwwj7gydl87br6-gcc-14.3.0-libgcc/lib
setting interpreter of /nix/store/ya1f5q8cvwdhk3f4pakz614bbh6jkrd4-surfer-0.4.0/bin/.surfer-wrapped
searching for dependencies of /nix/store/ya1f5q8cvwdhk3f4pakz614bbh6jkrd4-surfer-0.4.0/bin/.surfer-wrapped
    libssl.so.3 -> found: /nix/store/0837wpkjb27cr70bi3pc4g2rw5v9r63l-openssl-3.5.2/lib
    libcrypto.so.3 -> found: /nix/store/0837wpkjb27cr70bi3pc4g2rw5v9r63l-openssl-3.5.2/lib
    libgcc_s.so.1 -> found: /nix/store/8b9srwwmrwmh1yl613cwwj7gydl87br6-gcc-14.3.0-libgcc/lib
setting RPATH to: /nix/store/7gr1mq9q40xcxirsawn34kzxj8kmgcl6-wayland-1.24.0/lib:/nix/store/klv07fh03501djj4q146z6pl7ywc550w-libxkbcommon-1.11.0/lib:/nix/store/mgppy9n5qcj0i8g5n4zk0a2mdvnhgcf7-libglvnd-1.7.0/lib:/nix/store/nhn2bjwsbjgj5m0qd0py9fzz13q7yjzz-libx11-1.8.12/lib:/nix/store/ksk6xsnj5i79xfdi2m677gvnhaqs3hp9-libxcursor-1.2.3/lib:/nix/store/6nk1smsrxzsjcppwljylwa9swfiavfy1-libXi-1.8.2/lib:/nix/store/0837wpkjb27cr70bi3pc4g2rw5v9r63l-openssl-3.5.2/lib:/nix/store/8b9srwwmrwmh1yl613cwwj7gydl87br6-gcc-14.3.0-libgcc/lib
searching for dependencies of /nix/store/ya1f5q8cvwdhk3f4pakz614bbh6jkrd4-surfer-0.4.0/lib/liblibsurfer.so
    libssl.so.3 -> found: /nix/store/0837wpkjb27cr70bi3pc4g2rw5v9r63l-openssl-3.5.2/lib
    libcrypto.so.3 -> found: /nix/store/0837wpkjb27cr70bi3pc4g2rw5v9r63l-openssl-3.5.2/lib
    libgcc_s.so.1 -> found: /nix/store/8b9srwwmrwmh1yl613cwwj7gydl87br6-gcc-14.3.0-libgcc/lib
setting RPATH to: /nix/store/0837wpkjb27cr70bi3pc4g2rw5v9r63l-openssl-3.5.2/lib:/nix/store/8b9srwwmrwmh1yl613cwwj7gydl87br6-gcc-14.3.0-libgcc/lib
auto-patchelf: 0 dependencies could not be satisfied
/nix/store/ya1f5q8cvwdhk3f4pakz614bbh6jkrd4-surfer-0.4.0

  ```
