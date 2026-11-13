From: "taciturnaxolotl" <taciturnaxolotl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapidraw: 1.6.7 -> 1.6.9
Date: Fri, 13 Nov 2026 03:15:28 +0000
Message-ID: <586987.c6842722186@nixpkgs.nixlore.dev>
In-Reply-To: <586987@nixpkgs.nixlore.dev>
References: <586987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586987#issuecomment-6842722186
X-GitHub-Login: taciturnaxolotl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```logs
rapidraw>    Compiling tauri-plugin-single-instance v2.4.3
rapidraw>    Compiling trash v5.2.6
rapidraw>    Compiling lsdetect v0.3.0
rapidraw>    Compiling fern v0.7.1
rapidraw>    Compiling glam v0.33.5
rapidraw>    Compiling pollster v1.0.1
rapidraw> warning: linker stderr: object file (/nix/store/zjp7c0q83l4ab8fvz6vvhq2kcinanf71-rustc-1.99.1/lib/rustlib/aarch64-apple-darwin/lib/libobject-1a2966033c4bfec5.rlib(object-1a2966033c4bfec5.object.b88fe7d85af1f310-cgu.02.rcgu.o)) was built for newer macOS version (14.0) than being linked (13.0)
rapidraw>          object file (/nix/store/zjp7c0q83l4ab8fvz6vvhq2kcinanf71-rustc-1.99.1/lib/rustlib/aarch64-apple-darwin/lib/libaddr2line-06ab80de1a25bf47.rlib(addr2line-06ab80de1a25bf47.addr2line.8ce515a8d358cbbb-cgu.2.rcgu.o)) was built for newer macOS version (14.0) than being linked (13.0)
rapidraw>          object file (/nix/store/zjp7c0q83l4ab8fvz6vvhq2kcinanf71-rustc-1.99.1/lib/rustlib/aarch64-apple-darwin/lib/libgimli-762327bd45ac3336.rlib(lib.rmeta-link)) was built for newer macOS version (14.0) than being linked (13.0)
rapidraw>
rapidraw>          object file (/nix/store/zjp7c0q83l4ab8fvz6vvhq2kcinanf71-rustc-1.99.1/lib/rustlib/aarch64-apple-darwin/lib/librustc_std_workspace_alloc-da96f26b12f756ea.rlib(lib.rmeta)) was built for newer macOS version (14.0) than being linked (13.0)
rapidraw>          object file (/nix/store/zjp7c0q83l4ab8fvz6vvhq2kcinanf71-rustc-1.99.1/lib/rustlib/aarch64-apple-darwin/lib/liblibc-194ab97e26ba7fb2.rlib(libc-194ab97e26ba7fb2.libc.821b45f79b1f2fb1-cgu.1.rcgu.o)) was built for newer macOS version (14.0) than being linked (13.0)
rapidraw>
rapidraw>          object file (/nix/store/zjp7c0q83l4ab8fvz6vvhq2kcinanf71-rustc-1.99.1/lib/rustlib/aarch64-apple-darwin/lib/libgimli-762327bd45ac3336.rlib(gimli-762327bd45ac3336.gimli.a981608397be3d6a-cgu.02.rcgu.o)) was built for newer macOS version (14.0) than being linked (13.0)ld: object file (/nix/store/zjp7c0q83l4ab8fvz6vvhq2kcinanf71-rustc-1.99.1/lib/rustlib/aarch64-apple-darwin/lib/libstd-badf441de81807e5.rlib(lib.rmeta-link)) was built for newer macOS version (14.0) than being linked (13.0)
rapidraw>   |
rapidraw>   = note: `#[warn(linker_messages)]` on by default
rapidraw>
rapidraw> warning: `RapidRAW` (lib) generated 1 warning
rapidraw>     Finished `release` profile [optimized] target(s) in 14m 15s
rapidraw>        Built application at: /nix/var/nix/b/1ns275gl4valxzmc9fs89j3agp/source/target/aarch64-apple-darwin/release/rapidraw
rapidraw>     Bundling RapidRAW.app (/nix/var/nix/b/1ns275gl4valxzmc9fs89j3agp/source/target/aarch64-apple-darwin/release/bundle/macos/RapidRAW.app)
rapidraw>        Error failed to bundle project: failed to remove extra attributes from app bundle: `No such file or directory (os error 2)`
```
