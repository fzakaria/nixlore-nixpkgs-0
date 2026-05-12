From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jay: 1.12.0 -> 1.13.0
Date: Tue, 12 May 2026 09:09:48 +0000
Message-ID: <519295.c4428993223@nixpkgs.nixlore.dev>
In-Reply-To: <519295@nixpkgs.nixlore.dev>
References: <519295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519295#issuecomment-4428993223
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 519295 --pkgs=pkgsCross.aarch64-multiplatform --package jay`
Commit: `8e2c14db25775132d42776785f8774d701df5dc9`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- pkgsCross.aarch64-multiplatform.jay

---

Error logs: `x86_64-linux`

pkgsCross.aarch64-multiplatform.jay
<pre>  CC_x86_64-unknown-linux-gnu = None
  CC_x86_64_unknown_linux_gnu = None
  HOST_CC = None
  CC = Some(aarch64-unknown-linux-gnu-gcc)
  CC_KNOWN_WRAPPER_CUSTOM = None
  cargo:rerun-if-env-changed=CC_ENABLE_DEBUG_OUTPUT
  CRATE_CC_NO_DEFAULTS = None
  CFLAGS = None
  HOST_CFLAGS = None
  CFLAGS_x86_64_unknown_linux_gnu = None
  CFLAGS_x86_64-unknown-linux-gnu = None
  cargo:warning=aarch64-unknown-linux-gnu-gcc: error: unrecognized command-line option &#x27;-m64&#x27;

  --- stderr

  error occurred in cc-rs: command did not execute successfully (status code exit status: 1): LC_ALL=&quot;C&quot; &quot;aarch64-unknown-linux-gnu-gcc&quot; &quot;-O0&quot; &quot;-ffunction-sections&quot; &quot;-fdata-sections&quot; &quot;-fPIC&quot; &quot;-g&quot; &quot;-gdwarf-4&quot; &quot;-fno-omit-frame-pointer&quot; &quot;-m64&quot; &quot;-Wall&quot; &quot;-Wextra&quot; &quot;-std=c11&quot; &quot;-o&quot; &quot;/build/source/target/release/build/blake3-520206b72f08e8e1/out/b8423798394d5395-blake3_sse2_x86-64_unix.o&quot; &quot;-c&quot; &quot;c/blake3_sse2_x86-64_unix.S&quot;

warning: build failed, waiting for other jobs to finish...</pre>
