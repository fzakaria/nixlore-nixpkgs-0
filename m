From: "vytskalt" <vytskalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.aarch64-multiplatform.deno
Date: Fri, 22 May 2026 20:57:52 +0000
Message-ID: <428155.c4522651418@nixpkgs.nixlore.dev>
In-Reply-To: <428155@nixpkgs.nixlore.dev>
References: <428155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428155#issuecomment-4522651418
X-GitHub-Login: vytskalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It still doesn't work, now with a different error:
```
  --- stderr

  thread 'main' (3926) panicked at /build/deno-2.7.9-vendor/source-registry-0/aws-lc-sys-0.38.0/builder/cc_builder.rs:702:9:
  COMPILER: aarch64-unknown-linux-gnu-gccARGS: ["-O0", "-ffunction-sections", "-fdata-sections", "-fPIC", "-g", "-gdwarf-4", "-fno-omit-frame-pointer", "-m64", "-Wall", "-Wextra", "/build/deno-2.7.9-vendor/source-registry-0/aws-lc-sys-0.38.0/aws-lc/tests/compiler_features_tests/memcmp_invalid_stripped_check.c", "-Wno-unused-parameter", "-o", "/build/source/target/release/build/aws-lc-sys-af957892a690ce37/out/memcmp_invalid_stripped_check"]EXECUTED: trueERROR: aarch64-unknown-linux-gnu-gcc: error: unrecognized command-line option '-m64'
  OUTPUT: Failed to compile memcmp_invalid_stripped_check
              
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
[1m[33mwarning[0m: build failed, waiting for other jobs to finish...
```
