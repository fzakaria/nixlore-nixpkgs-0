From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushellPlugins.port_extension: init at 0.116.0
Date: Tue, 03 Nov 2026 19:24:32 +0000
Message-ID: <556575.c6613372787@nixpkgs.nixlore.dev>
In-Reply-To: <556575@nixpkgs.nixlore.dev>
References: <556575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556575#issuecomment-6613372787
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```

  nu_plugin_port_extension>    Compiling num-format v0.4.4
  nu_plugin_port_extension>    Compiling iana-time-zone v0.1.65
  nu_plugin_port_extension>    Compiling strip-ansi-escapes v0.2.1
  nu_plugin_port_extension>    Compiling objc2-open-directory v0.3.2
  nu_plugin_port_extension>    Compiling icu_segmenter v2.3.0
  nu_plugin_port_extension> error: failed to run custom build command for `libproc v0.14.11`
  nu_plugin_port_extension> 
  nu_plugin_port_extension> Caused by:
  nu_plugin_port_extension>   process didn't exit successfully: `/nix/build/nix-3546-1495889181/source/target/release/build/libproc-cd86f8763ad018e6/build-script-build` (exit status: 101)
  nu_plugin_port_extension>   --- stderr
  nu_plugin_port_extension> 
  nu_plugin_port_extension>   thread 'main' (27270) panicked at /nix/build/nix-3546-1495889181/nu_plugin_port_extension-0.116.0-vendor/source-registry-0/bindgen-0.72.1/lib.rs:616:27:
  nu_plugin_port_extension>   Unable to find libclang: "couldn't find any valid shared libraries matching: ['libclang.dylib'], set the `LIBCLANG_PATH` environment variable to a path where one of these files can be found (invalid: [])"
  nu_plugin_port_extension>   note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
  nu_plugin_port_extension> warning: build failed, waiting for other jobs to finish...
  error: Cannot build '/nix/store/jp7m2zddc216zcgmb71cywidb9sk2d7g-nu_plugin_port_extension-0.116.0.drv'.

```
