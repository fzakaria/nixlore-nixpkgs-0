From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.optax: 0.2.8 -> 0.2.9
Date: Thu, 12 Nov 2026 13:43:28 +0000
Message-ID: <587098.c6825268772@nixpkgs.nixlore.dev>
In-Reply-To: <587098@nixpkgs.nixlore.dev>
References: <587098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587098#issuecomment-6825268772
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 587098`
Commit: `e3981ea7c8a28b45d79526867c4f3e11c66a5afd`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- python313Packages.nutpie

  ✅ 67 packages built:

- python313Packages.blackjax
- python313Packages.equinox
- minari
- python313Packages.ale-py
- python313Packages.lineax
- python313Packages.optax
- python313Packages.optimistix
- python313Packages.ax-platform
- python313Packages.orbax-checkpoint
- python313Packages.orbax-export
- python313Packages.paramax
- python313Packages.retina-face
- python313Packages.rlax
- python313Packages.pettingzoo
- python313Packages.stable-baselines3
- python313Packages.syne-tune
- python313Packages.tensorflow-probability
- python313Packages.shimmy
- python313Packages.tianshou
- python313Packages.gymnasium
- python313Packages.torchrl
- python314Packages.blackjax
- python313Packages.cleanlab
- python314Packages.equinox
- python314Packages.ale-py
- python314Packages.flax
- python313Packages.brax
- frigate
- python313Packages.vmas
- python313Packages.optuna-dashboard
- python314Packages.lineax
- python314Packages.minari
- python314Packages.optax
- python313Packages.botorch
- python314Packages.optimistix
- python314Packages.paramax
- python314Packages.pettingzoo
- python314Packages.flowmc
- python313Packages.edward
- python314Packages.brax
- python313Packages.clu
- python313Packages.deepface
- python314Packages.skrl
- python314Packages.shimmy
- python313Packages.bambi
- python313Packages.distrax
- python314Packages.jaxopt
- python314Packages.vmas
- python313Packages.flowmc
- python313Packages.flax
- python314Packages.orbax-checkpoint
- python313Packages.dm-sonnet
- python314Packages.gymnasium
- python314Packages.lerobot
- python314Packages.evosax
- python313Packages.jaxopt
- python314Packages.stable-baselines3
- python313Packages.flowjax
- python313Packages.keras
- python313Packages.evosax
- python313Packages.lerobot
- python313Packages.mtcnn
- python313Packages.minari
- python313Packages.skrl
- python313Packages.waymax
- python314Packages.tianshou
- python313Packages.numpyro

---
### `aarch64-linux`

  ❌ 1 package failed to build:

- python313Packages.nutpie

  ✅ 64 packages built:

- python313Packages.blackjax
- python313Packages.lineax
- python313Packages.equinox
- minari
- python313Packages.optax
- python313Packages.paramax
- python313Packages.optimistix
- frigate
- python313Packages.orbax-export
- python313Packages.ale-py
- python313Packages.skrl
- python313Packages.stable-baselines3
- python313Packages.shimmy
- python313Packages.tensorflow-probability
- python313Packages.tianshou
- python313Packages.vmas
- python313Packages.waymax
- python314Packages.ale-py
- python314Packages.blackjax
- python313Packages.syne-tune
- python314Packages.equinox
- python313Packages.rlax
- python314Packages.brax
- python314Packages.flowmc
- python314Packages.gymnasium
- python314Packages.jaxopt
- python314Packages.lerobot
- python314Packages.lineax
- python314Packages.minari
- python314Packages.optax
- python314Packages.optimistix
- python314Packages.orbax-checkpoint
- python314Packages.paramax
- python314Packages.pettingzoo
- python314Packages.shimmy
- python314Packages.skrl
- python314Packages.stable-baselines3
- python314Packages.tianshou
- python314Packages.vmas
- python314Packages.flax
- python314Packages.evosax
- python313Packages.edward
- python313Packages.minari
- python313Packages.jaxopt
- python313Packages.bambi
- python313Packages.ax-platform
- python313Packages.flax
- python313Packages.cleanlab
- python313Packages.brax
- python313Packages.numpyro
- python313Packages.flowjax
- python313Packages.retina-face
- python313Packages.flowmc
- python313Packages.botorch
- python313Packages.evosax
- python313Packages.pettingzoo
- python313Packages.lerobot
- python313Packages.deepface
- python313Packages.gymnasium
- python313Packages.keras
- python313Packages.orbax-checkpoint
- python313Packages.distrax
- python313Packages.mtcnn
- python313Packages.optuna-dashboard

---
### `aarch64-darwin`

  ✅ 20 packages built:

- python313Packages.equinox
- python314Packages.blackjax
- python313Packages.lineax
- python313Packages.paramax
- python314Packages.lineax
- python314Packages.optax
- python314Packages.equinox
- python314Packages.optimistix
- python313Packages.optimistix
- python313Packages.blackjax
- python314Packages.paramax
- python313Packages.optax
- python314Packages.jaxopt
- python314Packages.flax
- python313Packages.jaxopt
- python313Packages.orbax-export
- python314Packages.flowmc
- python313Packages.orbax-checkpoint
- python314Packages.orbax-checkpoint
- python313Packages.flowmc

---

python313Packages.nutpie
<pre>  thread &#x27;main&#x27; (2698) panicked at /build/nutpie-0.16.11-vendor/source-registry-0/zstd-sys-2.0.16+zstd.1.5.7/build.rs:60:10:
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
  Caused by: Cargo build finished with &quot;exit status: 101&quot;: `env -u CARGO PYO3_BUILD_EXTENSION_MODULE=&quot;1&quot; PYO3_ENVIRONMENT_SIGNATURE=&quot;cpython-3.13-64bit&quot; PYO3_PYTHON=&quot;/nix/store/rm0rvb03awsc448vj2sifkynqjpz158x-python3-3.13.18/bin/python3.13&quot; PYTHON_SYS_EXECUTABLE=&quot;/nix/store/rm0rvb03awsc448vj2sifkynqjpz158x-python3-3.13.18/bin/python3.13&quot; &quot;cargo&quot; &quot;rustc&quot; &quot;--jobs&quot; &quot;64&quot; &quot;--profile&quot; &quot;release&quot; &quot;--features&quot; &quot;pyo3/extension-module&quot; &quot;--target&quot; &quot;x86_64-unknown-linux-gnu&quot; &quot;--message-format&quot; &quot;json-render-diagnostics&quot; &quot;--offline&quot; &quot;--manifest-path&quot; &quot;/build/source/Cargo.toml&quot; &quot;--lib&quot; &quot;--&quot; &quot;-C&quot; &quot;strip=symbols&quot;`</pre>

---

python313Packages.nutpie
<pre>  thread &#x27;main&#x27; (2004) panicked at /build/nutpie-0.16.11-vendor/source-registry-0/zstd-sys-2.0.16+zstd.1.5.7/build.rs:60:10:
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
  Caused by: Cargo build finished with &quot;exit status: 101&quot;: `env -u CARGO PYO3_BUILD_EXTENSION_MODULE=&quot;1&quot; PYO3_ENVIRONMENT_SIGNATURE=&quot;cpython-3.13-64bit&quot; PYO3_PYTHON=&quot;/nix/store/f97h3nihw6i6wwwkxk2yd033bvmy7m3f-python3-3.13.18/bin/python3.13&quot; PYTHON_SYS_EXECUTABLE=&quot;/nix/store/f97h3nihw6i6wwwkxk2yd033bvmy7m3f-python3-3.13.18/bin/python3.13&quot; &quot;cargo&quot; &quot;rustc&quot; &quot;--jobs&quot; &quot;20&quot; &quot;--profile&quot; &quot;release&quot; &quot;--features&quot; &quot;pyo3/extension-module&quot; &quot;--target&quot; &quot;aarch64-unknown-linux-gnu&quot; &quot;--message-format&quot; &quot;json-render-diagnostics&quot; &quot;--offline&quot; &quot;--manifest-path&quot; &quot;/build/source/Cargo.toml&quot; &quot;--lib&quot; &quot;--&quot; &quot;-C&quot; &quot;strip=symbols&quot;`</pre>
