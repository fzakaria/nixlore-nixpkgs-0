From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdht: init at 0.28
Date: Thu, 01 Oct 2026 15:52:00 +0000
Message-ID: <568362.c5935126600@nixpkgs.nixlore.dev>
In-Reply-To: <568362@nixpkgs.nixlore.dev>
References: <568362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568362#issuecomment-5935126600
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 568362`
Commit: `eb90c3b8f2f2b248fead2a5749fcb84910acc16f`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- libdht

---

libdht
<pre>structuredAttrs is enabled
Running phase: unpackPhase
unpacking source archive /nix/store/69pkwk7jp1ls374jvc71zpl8la74b2b9-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
ld: unknown option: -soname
clang: error: linker command failed with exit code 1 (use -v to see invocation)</pre>
