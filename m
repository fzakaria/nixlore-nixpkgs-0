From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prs: 0.5.2 -> 0.5.4
Date: Tue, 28 Oct 2025 07:47:23 +0000
Message-ID: <442179.r3387111239@nixpkgs.nixlore.dev>
In-Reply-To: <442179@nixpkgs.nixlore.dev>
References: <442179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442179#pullrequestreview-3387111239
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The darwin error only occurs in sandbox mode. We see the same result on the master branch.
I submitted PR #456387, but I think it is a separate issue. So, I approve this PR.

---

# Sandbox mode

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 442179`
Commit: `3729a61f882e0331bf41fde2da15d64a03a982aa`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- prs

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- prs

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- prs

---

Error logs: `x86_64-darwin`

prs
<pre>  CFLAGS_x86_64-apple-darwin = None
  cargo:warning=Inherited flag &quot;-fno-omit-frame-pointer&quot; is not supported by the currently used CC
  cargo:warning=Warning: supplying the --target x86_64-apple-macosx != x86_64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
  cargo:warning=error: unable to open output file &#x27;/homeless-shelter/.cache/clang/ModuleCache/1RCP6I13FNVCD/Cocoa-TE77IMISPHGW.pcm&#x27;: &#x27;No such file or directory&#x27;
  cargo:warning=In file included from objc/notify.m:1:
  cargo:warning=objc/notify.h:1:9: fatal error: could not build module &#x27;Cocoa&#x27;
  cargo:warning=    1 | #import &lt;Cocoa/Cocoa.h&gt;
  cargo:warning=      |  ~~~~~~~^
  cargo:warning=error: unable to open output file &#x27;/homeless-shelter/.cache/clang/ModuleCache/1RCP6I13FNVCD/CoreServices-HUBUVOOF7Z3V.pcm&#x27;: &#x27;No such file or directory&#x27;
  cargo:warning=error: unable to open output file &#x27;/homeless-shelter/.cache/clang/ModuleCache/1RCP6I13FNVCD/Foundation-3OK0OEGW5EJWT.pcm&#x27;: &#x27;No such file or directory&#x27;
  cargo:warning=error: unable to open output file &#x27;/homeless-shelter/.cache/clang/ModuleCache/1RCP6I13FNVCD/ObjectiveC-3D1RU5N0BCNOS.pcm&#x27;: &#x27;No such file or directory&#x27;
  cargo:warning=5 errors generated.

  --- stderr

  error occurred in cc-rs: command did not execute successfully (status code exit status: 1): env -u IPHONEOS_DEPLOYMENT_TARGET LC_ALL=&quot;C&quot; &quot;/nix/store/kihcn1ppp1bi8gv7hncwkaalyjx3lzdz-clang-wrapper-21.1.2/bin/cc&quot; &quot;-O3&quot; &quot;-ffunction-sections&quot; &quot;-fdata-sections&quot; &quot;-fPIC&quot; &quot;-m64&quot; &quot;--target=x86_64-apple-macosx&quot; &quot;-mmacosx-version-min=11.3&quot; &quot;-Wall&quot; &quot;-Wextra&quot; &quot;-fmodules&quot; &quot;-Wno-deprecated-declarations&quot; &quot;-mmacos-version-min=11.3&quot; &quot;-o&quot; &quot;/nix/var/nix/builds/nix-8685-2633925051/source/target/x86_64-apple-darwin/release/build/mac-notification-sys-d88249bd77fc30a1/out/54532c69c7c8f551-notify.o&quot; &quot;-c&quot; &quot;objc/notify.m&quot;

warning: build failed, waiting for other jobs to finish...</pre>

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- prs

---

Error logs: `aarch64-darwin`

prs
<pre>  CFLAGS_aarch64-apple-darwin = None
  cargo:warning=Inherited flag &quot;-fno-omit-frame-pointer&quot; is not supported by the currently used CC
  cargo:warning=Warning: supplying the --target arm64-apple-macosx != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
  cargo:warning=error: unable to open output file &#x27;/homeless-shelter/.cache/clang/ModuleCache/GV8VAI6JCX8V/Cocoa-32H614UWTBQSJ.pcm&#x27;: &#x27;No such file or directory&#x27;
  cargo:warning=In file included from objc/notify.m:1:
  cargo:warning=objc/notify.h:1:9: fatal error: could not build module &#x27;Cocoa&#x27;
  cargo:warning=    1 | #import &lt;Cocoa/Cocoa.h&gt;
  cargo:warning=      |  ~~~~~~~^
  cargo:warning=error: unable to open output file &#x27;/homeless-shelter/.cache/clang/ModuleCache/GV8VAI6JCX8V/CoreServices-GQX8NKTD53AI.pcm&#x27;: &#x27;No such file or directory&#x27;
  cargo:warning=error: unable to open output file &#x27;/homeless-shelter/.cache/clang/ModuleCache/GV8VAI6JCX8V/Foundation-17K0VR2A472DR.pcm&#x27;: &#x27;No such file or directory&#x27;
  cargo:warning=error: unable to open output file &#x27;/homeless-shelter/.cache/clang/ModuleCache/GV8VAI6JCX8V/ObjectiveC-AKPBVWLKD5FA.pcm&#x27;: &#x27;No such file or directory&#x27;
  cargo:warning=5 errors generated.

  --- stderr

  error occurred in cc-rs: command did not execute successfully (status code exit status: 1): env -u IPHONEOS_DEPLOYMENT_TARGET LC_ALL=&quot;C&quot; &quot;/nix/store/xbi504848gn164lwzv2x2rclwvjxw7w1-clang-wrapper-21.1.2/bin/cc&quot; &quot;-O3&quot; &quot;-ffunction-sections&quot; &quot;-fdata-sections&quot; &quot;-fPIC&quot; &quot;--target=arm64-apple-macosx&quot; &quot;-mmacosx-version-min=11.3&quot; &quot;-Wall&quot; &quot;-Wextra&quot; &quot;-fmodules&quot; &quot;-Wno-deprecated-declarations&quot; &quot;-mmacos-version-min=11.3&quot; &quot;-o&quot; &quot;/nix/var/nix/builds/nix-31499-1998097292/source/target/aarch64-apple-darwin/release/build/mac-notification-sys-e44a989abc402036/out/54532c69c7c8f551-notify.o&quot; &quot;-c&quot; &quot;objc/notify.m&quot;

warning: build failed, waiting for other jobs to finish...</pre>

---

# Non-sandbox mode

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 442179`
Commit: `3729a61f882e0331bf41fde2da15d64a03a982aa`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- prs

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- prs

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- prs

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- prs

Reviewed-by: kachick <kachick@users.noreply.github.com>
