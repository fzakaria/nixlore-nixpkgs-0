From: "taciturnaxolotl" <taciturnaxolotl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapidraw: 1.6.7 -> 1.6.9
Date: Fri, 13 Nov 2026 00:29:17 +0000
Message-ID: <586987.c6840064153@nixpkgs.nixlore.dev>
In-Reply-To: <586987@nixpkgs.nixlore.dev>
References: <586987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586987#issuecomment-6840064153
X-GitHub-Login: taciturnaxolotl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 586987`
Commit: `14e26fb426aea6b9e334b8faa6cf5035a47ae352`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- rapidraw

---

rapidraw
<pre>   Compiling lsdetect v0.3.0
   Compiling fern v0.7.1
   Compiling glam v0.33.5
   Compiling pollster v1.0.1
warning: linker stderr: object file (/nix/store/zjp7c0q83l4ab8fvz6vvhq2kcinanf71-rustc-1.99.1/lib/rustlib/aarch64-apple-darwin/lib/libobject-1a2966033c4bfec5.rlib(object-1a2966033c4bfec5.object.b88fe7d85af1f310-cgu.02.rcgu.o)) was built for newer macOS version (14.0) than being linked (13.0)
         object file (/nix/store/zjp7c0q83l4ab8fvz6vvhq2kcinanf71-rustc-1.99.1/lib/rustlib/aarch64-apple-darwin/lib/libaddr2line-06ab80de1a25bf47.rlib(addr2line-06ab80de1a25bf47.addr2line.8ce515a8d358cbbb-cgu.2.rcgu.o)) was built for newer macOS version (14.0) than being linked (13.0)
         object file (/nix/store/zjp7c0q83l4ab8fvz6vvhq2kcinanf71-rustc-1.99.1/lib/rustlib/aarch64-apple-darwin/lib/libgimli-762327bd45ac3336.rlib(lib.rmeta-link)) was built for newer macOS version (14.0) than being linked (13.0)

         object file (/nix/store/zjp7c0q83l4ab8fvz6vvhq2kcinanf71-rustc-1.99.1/lib/rustlib/aarch64-apple-darwin/lib/librustc_std_workspace_alloc-da96f26b12f756ea.rlib(lib.rmeta)) was built for newer macOS version (14.0) than being linked (13.0)
         object file (/nix/store/zjp7c0q83l4ab8fvz6vvhq2kcinanf71-rustc-1.99.1/lib/rustlib/aarch64-apple-darwin/lib/liblibc-194ab97e26ba7fb2.rlib(libc-194ab97e26ba7fb2.libc.821b45f79b1f2fb1-cgu.1.rcgu.o)) was built for newer macOS version (14.0) than being linked (13.0)

         object file (/nix/store/zjp7c0q83l4ab8fvz6vvhq2kcinanf71-rustc-1.99.1/lib/rustlib/aarch64-apple-darwin/lib/libgimli-762327bd45ac3336.rlib(gimli-762327bd45ac3336.gimli.a981608397be3d6a-cgu.02.rcgu.o)) was built for newer macOS version (14.0) than being linked (13.0)ld: object file (/nix/store/zjp7c0q83l4ab8fvz6vvhq2kcinanf71-rustc-1.99.1/lib/rustlib/aarch64-apple-darwin/lib/libstd-badf441de81807e5.rlib(lib.rmeta-link)) was built for newer macOS version (14.0) than being linked (13.0)
  |
  = note: `#[warn(linker_messages)]` on by default

warning: `RapidRAW` (lib) generated 1 warning
    Finished `release` profile [optimized] target(s) in 14m 15s
       Built application at: /nix/var/nix/b/1ns275gl4valxzmc9fs89j3agp/source/target/aarch64-apple-darwin/release/rapidraw
    Bundling RapidRAW.app (/nix/var/nix/b/1ns275gl4valxzmc9fs89j3agp/source/target/aarch64-apple-darwin/release/bundle/macos/RapidRAW.app)
       Error failed to bundle project: failed to remove extra attributes from app bundle: `No such file or directory (os error 2)`</pre>
