From: "Rickyxrc" <Rickyxrc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-spellcheck: fix build with gcc15
Date: Fri, 02 Jan 2026 01:43:49 +0000
Message-ID: <475996.c3704314849@nixpkgs.nixlore.dev>
In-Reply-To: <475996@nixpkgs.nixlore.dev>
References: <475996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475996#issuecomment-3704314849
X-GitHub-Login: Rickyxrc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 475996`
Commit: `58d057e6133fe425c367a2a41bb6912c97fe4b7a`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- cargo-spellcheck

---

Error logs: `aarch64-darwin`

cargo-spellcheck
<pre>  MACOSX_DEPLOYMENT_TARGET = Some(14.0)
  HOST = Some(aarch64-apple-darwin)
  cargo:rerun-if-env-changed=CXXFLAGS
  CXXFLAGS = None
  cargo:rerun-if-env-changed=HOST_CXXFLAGS
  HOST_CXXFLAGS = None
  cargo:rerun-if-env-changed=CXXFLAGS_aarch64_apple_darwin
  CXXFLAGS_aarch64_apple_darwin = None
  cargo:rerun-if-env-changed=CXXFLAGS_aarch64-apple-darwin
  CXXFLAGS_aarch64-apple-darwin = None
  cargo:warning=Inherited flag &quot;-fno-omit-frame-pointer&quot; is not supported by the currently used CC
  cargo:warning=error: invalid argument &#x27;-std=gnu17&#x27; not allowed with &#x27;C++&#x27;

  --- stderr

  error occurred in cc-rs: command did not execute successfully (status code exit status: 1): env -u IPHONEOS_DEPLOYMENT_TARGET LC_ALL=&quot;C&quot; &quot;/nix/store/8yy15sk3826gb00zp44xxrm8by9i3ia0-clang-wrapper-21.1.7/bin/c++&quot; &quot;-O3&quot; &quot;-ffunction-sections&quot; &quot;-fdata-sections&quot; &quot;-fPIC&quot; &quot;-gdwarf-2&quot; &quot;-fno-omit-frame-pointer&quot; &quot;-arch&quot; &quot;arm64&quot; &quot;-mmacosx-version-min=14.0&quot; &quot;-Wall&quot; &quot;-Wextra&quot; &quot;-DBUILDING_LIBHUNSPELL=1&quot; &quot;-o&quot; &quot;/nix/var/nix/builds/nix-3990-2744708906/source/target/aarch64-apple-darwin/release/build/hunspell-sys-24f7cee7d014572d/out/94493110a8168039-affentry.o&quot; &quot;-c&quot; &quot;vendor/src/hunspell/affentry.cxx&quot;

warning: build failed, waiting for other jobs to finish...</pre>
