From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sage: sage-tests take too long to run (24+ hrs) on aarch64-darwin
Date: Sun, 26 Jul 2026 15:15:44 +0000
Message-ID: <545650.c5084087615@nixpkgs.nixlore.dev>
In-Reply-To: <545650@nixpkgs.nixlore.dev>
References: <545650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545650#issuecomment-5084087615
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For my own future reference, the previous Darwin problem was the inverse of the x86-64 problem I described above:

```

[1213/1773] Linking target src/sage/libs/eclib/mwrank.cpython-314-darwin.so
FAILED: [code=1] src/sage/libs/eclib/mwrank.cpython-314-darwin.so 
clang++  -o src/sage/libs/eclib/mwrank.cpython-314-darwin.so src/sage/libs/eclib/mwrank.cpython-314-darwin.so.p/meson-generated_src_sage_libs_eclib_mwrank.pyx.cpp.o -Wl,-dead_strip_dylibs -Wl,-headerpad_max_install_names -Wl,-undefined,dynamic_lookup -bundle -Wl,-undefined,dynamic_lookup /nix/store/m0rsgyqnk0hsc9bsid7kf7vdqlhpm7j5-eclib-20250627/lib/libec.dylib -lecl /nix/store/qc0hcvwbv9fhnx57pc4ki0z9m376jk1y-flint-3.6.0/lib/libflint.dylib /nix/store/laz33q7r0h804hars6yn8yfcvlmg2a61-gmp-with-cxx-6.3.0/lib/libgmp.dylib /nix/store/zsz53q9v6vwza8sxc699x01brpx1n1g8-mpfr-4.2.2/lib/libmpfr.dylib
ld: illegal thread local variable reference to regular symbol __ZN3NTL2RR4precE for architecture arm64
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
```
