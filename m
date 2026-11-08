From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nu-lint: 1.3.0 -> 1.9.1
Date: Sun, 08 Nov 2026 18:22:01 +0000
Message-ID: <578923.c6725287060@nixpkgs.nixlore.dev>
In-Reply-To: <578923@nixpkgs.nixlore.dev>
References: <578923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578923#issuecomment-6725287060
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 578923`
Commit: `06560707ad83cdc64d94e420f322da52020dfe07`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- nu-lint

---

nu-lint
<pre>  Most likely, you need to install a pkg-config package for your OS.
  Try `apt install pkg-config`, or `yum install pkg-config`, or `brew install pkgconf`
  or `pkg install pkg-config`, or `apk add pkgconfig` depending on your distribution.

  If you&#x27;ve already installed it, ensure the pkg-config command is one of the
  directories in the PATH environment variable.

  If you did not expect this build to link to a pre-installed system library,
  then check documentation of the libgit2-sys crate for an option to
  build the library from source, or disable features or dependencies
  that require pkg-config.

  --- stderr

  thread &#x27;main&#x27; (5815) panicked at /build/nu-lint-1.7.1-vendor/source-registry-0/libgit2-sys-0.18.8+1.9.7/build.rs:100:13:
  The environment variable `LIBGIT2_NO_VENDOR` has been set but no compatible system libgit2 could be found.
  The build is now aborting. To disable, unset the variable or use `LIBGIT2_NO_VENDOR=0`.

  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>
