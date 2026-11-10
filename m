From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.arro3-io: fix system libs
Date: Tue, 10 Nov 2026 02:47:56 +0000
Message-ID: <578849.c6757543818@nixpkgs.nixlore.dev>
In-Reply-To: <578849@nixpkgs.nixlore.dev>
References: <578849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578849#issuecomment-6757543818
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 578849`
Commit: `5155db6e8209f6a93863f112696c5dbbfa7d2418`

---
### `x86_64-linux`

  ❌ 17 packages failed to build:

- python313Packages.async-geotiff
- glitchtip
- crewai
- python313Packages.deltalake
- python313Packages.lancedb
- python313Packages.geoarrow-rust-io
- python313Packages.crewai
- python313Packages.daft
- python314Packages.deltalake
- python314Packages.geoarrow-rust-io
- python314Packages.lancedb
- python314Packages.async-geotiff
- python313Packages.rio-tiler
- python313Packages.nutpie
- python314Packages.rio-tiler
- python314Packages.daft
- python314Packages.crewai

  ✅ 64 packages built:

- apache-airflow
- python313Packages.arro3-compute
- python313Packages.arro3-core
- python313Packages.arro3-io
- exegol
- pandera
- aclpubcheck
- markitdown
- contact
- adscan
- python313Packages.async-tiff
- python313Packages.datafusion
- markitdown-mcp
- meshtastic
- hindsight-api-slim
- convertx
- python313Packages.obstore
- python313Packages.pandas-stubs
- python313Packages.pandantic
- python313Packages.mlcroissant
- python313Packages.geoarrow-rust-core
- python313Packages.pyiceberg
- python313Packages.pylance
- python313Packages.pdfplumber
- alpaca
- cgt-calc
- python313Packages.storage3
- python313Packages.pandera
- python314Packages.arro3-core
- python314Packages.arro3-io
- python313Packages.tensorflow-datasets
- python313Packages.supabase
- python313Packages.layoutparser
- python314Packages.async-tiff
- python314Packages.datafusion
- python313Packages.markitdown
- python314Packages.geoarrow-rust-core
- python313Packages.dm-sonnet
- python313Packages.unstructured-inference
- python314Packages.markitdown
- python314Packages.obstore
- python314Packages.pandas-stubs
- python314Packages.meshtastic
- python314Packages.pdfplumber
- python314Packages.pyiceberg
- python314Packages.pylance
- python314Packages.pandera
- python313Packages.meshtastic
- python314Packages.supabase
- python313Packages.vegafusion
- python314Packages.earth2studio
- tocpdf
- python314Packages.vegafusion
- python314Packages.storage3
- python313Packages.rerun-sdk
- python314Packages.layoutparser
- python314Packages.mlcroissant
- python314Packages.pandantic
- python314Packages.rerun-sdk
- python314Packages.unstructured-inference
- python313Packages.clu
- python314Packages.arro3-compute
- unstructured-api
- python313Packages.earth2studio

---

Error logs: `x86_64-linux`

python313Packages.async-geotiff
<pre>source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/uv.lock&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...

ERROR Unmet dependencies (checked against /nix/store/rm0rvb03awsc448vj2sifkynqjpz158x-python3-3.13.18/bin/python3.13):
	uv_build&lt;0.13.0,&gt;=0.8.8
		wanted: &lt;0.13.0,&gt;=0.8.8
		found: 0.13.4</pre>

python313Packages.deltalake
<pre>  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_SYSROOT_DIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR
  cargo:warning=Only dynamic crypto library found in system install; using dynamic linking.
  cargo:warning=Ignoring candidate AWS-LC at /nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev: Failed to read /nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev/include/openssl/base.h: No such file or directory (os error 2)
  cargo:warning=Only dynamic crypto library found in system install; using dynamic linking.
  cargo:warning=Ignoring candidate AWS-LC at /nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev: Failed to read /nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev/include/openssl/base.h: No such file or directory (os error 2)

  --- stderr

  thread &#x27;main&#x27; (1306) panicked at /build/cargo-deps-vendor/source-registry-0/aws-lc-sys-0.45.0/builder/main.rs:767:9:
  AWS_LC_SYS_USE_SYSTEM=1 requires a system-installed AWS-LC, but none was found.
  Set AWS_LC_SYS_SYSTEM_DIR to point at an install, provide OPENSSL_DIR, or unset AWS_LC_SYS_USE_SYSTEM to build from source.
  Re-run with `-vv` to see why each discovered candidate was rejected.
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
💥 maturin failed
  Caused by: Failed to build a native library through cargo
  Caused by: Cargo build finished with &quot;exit status: 101&quot;: `env -u CARGO PYO3_BUILD_EXTENSION_MODULE=&quot;1&quot; PYO3_CONFIG_FILE=&quot;/build/deltalake-1.6.6/target/maturin/pyo3-config-x86_64-unknown-linux-gnu-3.13-abi3.txt&quot; PYO3_ENVIRONMENT_SIGNATURE=&quot;cpython-3.13-64bit&quot; PYO3_PYTHON=&quot;/nix/store/rm0rvb03awsc448vj2sifkynqjpz158x-python3-3.13.18/bin/python3.13&quot; PYTHON_SYS_EXECUTABLE=&quot;/nix/store/rm0rvb03awsc448vj2sifkynqjpz158x-python3-3.13.18/bin/python3.13&quot; &quot;cargo&quot; &quot;rustc&quot; &quot;--jobs&quot; &quot;8&quot; &quot;--profile&quot; &quot;release&quot; &quot;--target&quot; &quot;x86_64-unknown-linux-gnu&quot; &quot;--message-format&quot; &quot;json-render-diagnostics&quot; &quot;--offline&quot; &quot;--manifest-path&quot; &quot;/build/deltalake-1.6.6/python/Cargo.toml&quot; &quot;--lib&quot; &quot;--&quot; &quot;-C&quot; &quot;strip=symbols&quot;`</pre>

python313Packages.lancedb
<pre>  pkg-config output:
    Package libzstd was not found in the pkg-config search path.
    Perhaps you should add the directory containing `libzstd.pc&#x27;
    to the PKG_CONFIG_PATH environment variable
    No package &#x27;libzstd&#x27; found

  The system library `libzstd` required by crate `zstd-sys` was not found.
  The file `libzstd.pc` needs to be installed and the PKG_CONFIG_PATH environment variable must contain its parent directory.
  PKG_CONFIG_PATH contains the following:
      - /nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev/lib/pkgconfig
      - /nix/store/rm0rvb03awsc448vj2sifkynqjpz158x-python3-3.13.18/lib/pkgconfig
      - /nix/store/adiyhly3161q7q857959hzc905pi9zdc-python3.13-numpy-2.5.4/lib/pkgconfig

  HINT: you may need to install a package such as libzstd, libzstd-dev or libzstd-devel.

  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
💥 maturin failed
  Caused by: Failed to build a native library through cargo
  Caused by: Cargo build finished with &quot;exit status: 101&quot;: `env -u CARGO PYO3_BUILD_EXTENSION_MODULE=&quot;1&quot; PYO3_ENVIRONMENT_SIGNATURE=&quot;cpython-3.13-64bit&quot; PYO3_PYTHON=&quot;/nix/store/rm0rvb03awsc448vj2sifkynqjpz158x-python3-3.13.18/bin/python3.13&quot; PYTHON_SYS_EXECUTABLE=&quot;/nix/store/rm0rvb03awsc448vj2sifkynqjpz158x-python3-3.13.18/bin/python3.13&quot; &quot;cargo&quot; &quot;rustc&quot; &quot;--jobs&quot; &quot;8&quot; &quot;--profile&quot; &quot;release&quot; &quot;--target&quot; &quot;x86_64-unknown-linux-gnu&quot; &quot;--message-format&quot; &quot;json-render-diagnostics&quot; &quot;--offline&quot; &quot;--manifest-path&quot; &quot;/build/source/python/Cargo.toml&quot; &quot;--lib&quot; &quot;--&quot; &quot;-C&quot; &quot;strip=symbols&quot;`</pre>

python313Packages.geoarrow-rust-io
<pre>  thread &#x27;main&#x27; (3616) panicked at /build/geoarrow-rust-vendor-0.6.3-vendor/source-registry-0/zstd-sys-2.0.16+zstd.1.5.7/build.rs:60:10:
  Can&#x27;t probe for zstd in pkg-config: Could not run `PKG_CONFIG_ALLOW_SYSTEM_LIBS=1 PKG_CONFIG_ALLOW_SYSTEM_CFLAGS=1 pkg-config --static --libs --cflags libzstd`
  The pkg-config command could not be found.

  Most likely, you need to install a pkg-config package for your OS.
  Try `apt install pkg-config`, or `yum install pkg-config`, or `brew install pkgconf`
  or `pkg install pkg-config`, or `apk add pkgconfig` depending on your distribution.

  If you&#x27;ve already installed it, ensure the pkg-config command is one of the
  directories in the PATH environment variable.

  If you did not expect this build to link to a pre-installed system library,
  then check documentation of the zstd-sys crate for an option to
  build the library from source, or disable features or dependencies
  that require pkg-config.
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
💥 maturin failed
  Caused by: Failed to build a native library through cargo
  Caused by: Cargo build finished with &quot;exit status: 101&quot;: `env -u CARGO PYO3_BUILD_EXTENSION_MODULE=&quot;1&quot; PYO3_ENVIRONMENT_SIGNATURE=&quot;cpython-3.13-64bit&quot; PYO3_PYTHON=&quot;/nix/store/rm0rvb03awsc448vj2sifkynqjpz158x-python3-3.13.18/bin/python3.13&quot; PYTHON_SYS_EXECUTABLE=&quot;/nix/store/rm0rvb03awsc448vj2sifkynqjpz158x-python3-3.13.18/bin/python3.13&quot; &quot;cargo&quot; &quot;rustc&quot; &quot;--jobs&quot; &quot;8&quot; &quot;--profile&quot; &quot;release&quot; &quot;--features&quot; &quot;pyo3/extension-module&quot; &quot;--target&quot; &quot;x86_64-unknown-linux-gnu&quot; &quot;--message-format&quot; &quot;json-render-diagnostics&quot; &quot;--offline&quot; &quot;--manifest-path&quot; &quot;/build/source/python/geoarrow-io/Cargo.toml&quot; &quot;--lib&quot; &quot;--&quot; &quot;-C&quot; &quot;strip=symbols&quot;`</pre>

python314Packages.deltalake
<pre>  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_SYSROOT_DIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR
  cargo:warning=Only dynamic crypto library found in system install; using dynamic linking.
  cargo:warning=Ignoring candidate AWS-LC at /nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev: Failed to read /nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev/include/openssl/base.h: No such file or directory (os error 2)
  cargo:warning=Only dynamic crypto library found in system install; using dynamic linking.
  cargo:warning=Ignoring candidate AWS-LC at /nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev: Failed to read /nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev/include/openssl/base.h: No such file or directory (os error 2)

  --- stderr

  thread &#x27;main&#x27; (1280) panicked at /build/cargo-deps-vendor/source-registry-0/aws-lc-sys-0.45.0/builder/main.rs:767:9:
  AWS_LC_SYS_USE_SYSTEM=1 requires a system-installed AWS-LC, but none was found.
  Set AWS_LC_SYS_SYSTEM_DIR to point at an install, provide OPENSSL_DIR, or unset AWS_LC_SYS_USE_SYSTEM to build from source.
  Re-run with `-vv` to see why each discovered candidate was rejected.
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
💥 maturin failed
  Caused by: Failed to build a native library through cargo
  Caused by: Cargo build finished with &quot;exit status: 101&quot;: `env -u CARGO PYO3_BUILD_EXTENSION_MODULE=&quot;1&quot; PYO3_CONFIG_FILE=&quot;/build/deltalake-1.6.6/target/maturin/pyo3-config-x86_64-unknown-linux-gnu-3.14-abi3.txt&quot; PYO3_ENVIRONMENT_SIGNATURE=&quot;cpython-3.14-64bit&quot; PYO3_PYTHON=&quot;/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/bin/python3.14&quot; PYTHON_SYS_EXECUTABLE=&quot;/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/bin/python3.14&quot; &quot;cargo&quot; &quot;rustc&quot; &quot;--jobs&quot; &quot;8&quot; &quot;--profile&quot; &quot;release&quot; &quot;--target&quot; &quot;x86_64-unknown-linux-gnu&quot; &quot;--message-format&quot; &quot;json-render-diagnostics&quot; &quot;--offline&quot; &quot;--manifest-path&quot; &quot;/build/deltalake-1.6.6/python/Cargo.toml&quot; &quot;--lib&quot; &quot;--&quot; &quot;-C&quot; &quot;strip=symbols&quot;`</pre>

python314Packages.geoarrow-rust-io
<pre>  thread &#x27;main&#x27; (3618) panicked at /build/geoarrow-rust-vendor-0.6.3-vendor/source-registry-0/zstd-sys-2.0.16+zstd.1.5.7/build.rs:60:10:
  Can&#x27;t probe for zstd in pkg-config: Could not run `PKG_CONFIG_ALLOW_SYSTEM_LIBS=1 PKG_CONFIG_ALLOW_SYSTEM_CFLAGS=1 pkg-config --static --libs --cflags libzstd`
  The pkg-config command could not be found.

  Most likely, you need to install a pkg-config package for your OS.
  Try `apt install pkg-config`, or `yum install pkg-config`, or `brew install pkgconf`
  or `pkg install pkg-config`, or `apk add pkgconfig` depending on your distribution.

  If you&#x27;ve already installed it, ensure the pkg-config command is one of the
  directories in the PATH environment variable.

  If you did not expect this build to link to a pre-installed system library,
  then check documentation of the zstd-sys crate for an option to
  build the library from source, or disable features or dependencies
  that require pkg-config.
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
💥 maturin failed
  Caused by: Failed to build a native library through cargo
  Caused by: Cargo build finished with &quot;exit status: 101&quot;: `env -u CARGO PYO3_BUILD_EXTENSION_MODULE=&quot;1&quot; PYO3_ENVIRONMENT_SIGNATURE=&quot;cpython-3.14-64bit&quot; PYO3_PYTHON=&quot;/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/bin/python3.14&quot; PYTHON_SYS_EXECUTABLE=&quot;/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/bin/python3.14&quot; &quot;cargo&quot; &quot;rustc&quot; &quot;--jobs&quot; &quot;8&quot; &quot;--profile&quot; &quot;release&quot; &quot;--features&quot; &quot;pyo3/extension-module&quot; &quot;--target&quot; &quot;x86_64-unknown-linux-gnu&quot; &quot;--message-format&quot; &quot;json-render-diagnostics&quot; &quot;--offline&quot; &quot;--manifest-path&quot; &quot;/build/source/python/geoarrow-io/Cargo.toml&quot; &quot;--lib&quot; &quot;--&quot; &quot;-C&quot; &quot;strip=symbols&quot;`</pre>

python314Packages.lancedb
<pre>  pkg-config output:
    Package libzstd was not found in the pkg-config search path.
    Perhaps you should add the directory containing `libzstd.pc&#x27;
    to the PKG_CONFIG_PATH environment variable
    No package &#x27;libzstd&#x27; found

  The system library `libzstd` required by crate `zstd-sys` was not found.
  The file `libzstd.pc` needs to be installed and the PKG_CONFIG_PATH environment variable must contain its parent directory.
  PKG_CONFIG_PATH contains the following:
      - /nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev/lib/pkgconfig
      - /nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/lib/pkgconfig
      - /nix/store/pbaghawc5fpv615wfa0l8rdiq2z9f040-python3.14-numpy-2.5.4/lib/pkgconfig

  HINT: you may need to install a package such as libzstd, libzstd-dev or libzstd-devel.

  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
💥 maturin failed
  Caused by: Failed to build a native library through cargo
  Caused by: Cargo build finished with &quot;exit status: 101&quot;: `env -u CARGO PYO3_BUILD_EXTENSION_MODULE=&quot;1&quot; PYO3_ENVIRONMENT_SIGNATURE=&quot;cpython-3.14-64bit&quot; PYO3_PYTHON=&quot;/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/bin/python3.14&quot; PYTHON_SYS_EXECUTABLE=&quot;/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/bin/python3.14&quot; &quot;cargo&quot; &quot;rustc&quot; &quot;--jobs&quot; &quot;8&quot; &quot;--profile&quot; &quot;release&quot; &quot;--target&quot; &quot;x86_64-unknown-linux-gnu&quot; &quot;--message-format&quot; &quot;json-render-diagnostics&quot; &quot;--offline&quot; &quot;--manifest-path&quot; &quot;/build/source/python/Cargo.toml&quot; &quot;--lib&quot; &quot;--&quot; &quot;-C&quot; &quot;strip=symbols&quot;`</pre>

python314Packages.async-geotiff
<pre>source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/uv.lock&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...

ERROR Unmet dependencies (checked against /nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/bin/python3.14):
	uv_build&lt;0.13.0,&gt;=0.8.8
		wanted: &lt;0.13.0,&gt;=0.8.8
		found: 0.13.4</pre>

python313Packages.nutpie
<pre>  thread &#x27;main&#x27; (1737) panicked at /build/nutpie-0.16.11-vendor/source-registry-0/zstd-sys-2.0.16+zstd.1.5.7/build.rs:60:10:
  Can&#x27;t probe for zstd in pkg-config: Could not run `PKG_CONFIG_ALLOW_SYSTEM_LIBS=1 PKG_CONFIG_ALLOW_SYSTEM_CFLAGS=1 pkg-config --static --libs --cflags libzstd`
  The pkg-config command could not be found.

  Most likely, you need to install a pkg-config package for your OS.
  Try `apt install pkg-config`, or `yum install pkg-config`, or `brew install pkgconf`
  or `pkg install pkg-config`, or `apk add pkgconfig` depending on your distribution.

  If you&#x27;ve already installed it, ensure the pkg-config command is one of the
  directories in the PATH environment variable.

  If you did not expect this build to link to a pre-installed system library,
  then check documentation of the zstd-sys crate for an option to
  build the library from source, or disable features or dependencies
  that require pkg-config.
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
💥 maturin failed
  Caused by: Failed to build a native library through cargo
  Caused by: Cargo build finished with &quot;exit status: 101&quot;: `env -u CARGO PYO3_BUILD_EXTENSION_MODULE=&quot;1&quot; PYO3_ENVIRONMENT_SIGNATURE=&quot;cpython-3.13-64bit&quot; PYO3_PYTHON=&quot;/nix/store/rm0rvb03awsc448vj2sifkynqjpz158x-python3-3.13.18/bin/python3.13&quot; PYTHON_SYS_EXECUTABLE=&quot;/nix/store/rm0rvb03awsc448vj2sifkynqjpz158x-python3-3.13.18/bin/python3.13&quot; &quot;cargo&quot; &quot;rustc&quot; &quot;--jobs&quot; &quot;8&quot; &quot;--profile&quot; &quot;release&quot; &quot;--features&quot; &quot;pyo3/extension-module&quot; &quot;--target&quot; &quot;x86_64-unknown-linux-gnu&quot; &quot;--message-format&quot; &quot;json-render-diagnostics&quot; &quot;--offline&quot; &quot;--manifest-path&quot; &quot;/build/source/Cargo.toml&quot; &quot;--lib&quot; &quot;--&quot; &quot;-C&quot; &quot;strip=symbols&quot;`</pre>
