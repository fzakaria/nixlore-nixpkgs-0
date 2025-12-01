From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] modrinth-app-unwrapped: 0.10.5 -> 0.10.23
Date: Mon, 01 Dec 2025 18:17:17 +0000
Message-ID: <466573.c3598150282@nixpkgs.nixlore.dev>
In-Reply-To: <466573@nixpkgs.nixlore.dev>
References: <466573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466573#issuecomment-3598150282
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I seems it cidre causing issues to build not finding a dir.

```
error: failed to run custom build command for `cidre v0.11.3`

Caused by:

process didn't exit successfully: /nix/build/nix-14596-1689605405/source/target/release/build/cidre-5bfc87287549a064/build-script-build (exit status: 101)

--- stdout

cargo:rustc-link-lib=clang_rt.osx

cargo:rustc-link-search=/nix/store/qk20nysrc2170f1mal5k6r0axqn6jmfj-clang-wrapper-21.1.2/resource-root/lib/darwin

cargo:rerun-if-changed=./pomace/

--- stderr

thread 'main' (164539) panicked at /nix/build/nix-14596-1689605405/modrinth-app-unwrapped-0.10.21-vendor/cidre-0.11.3/build.rs:131:14:

called Result::unwrap() on an Err value: Os { code: 2, kind: NotFound, message: "No such file or directory" }

note: run with RUST_BACKTRACE=1 environment variable to display a backtrace

warning: build failed, waiting for other jobs to finish...

Error failed to build app: failed to build app
```
