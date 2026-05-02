From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uboot*: use structuredAttrs instead of passAsFile
Date: Sat, 02 May 2026 10:14:58 +0000
Message-ID: <515673.c4363570703@nixpkgs.nixlore.dev>
In-Reply-To: <515673@nixpkgs.nixlore.dev>
References: <515673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515673#issuecomment-4363570703
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 515673`
Commit: `123bc61355d0b677d29d621ba0b2313c1c13aef6`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- diffoscope
- diffoscope.dist
- diffoscope.man

  :white_check_mark: 13 packages built:

- android-image-kitchen
- dumpyara
- dumpyara.dist
- python313Packages.sebaubuntu-libs
- python313Packages.sebaubuntu-libs.dist
- python314Packages.sebaubuntu-libs
- python314Packages.sebaubuntu-libs.dist
- ubootPythonTools.binman
- ubootPythonTools.binman.dist
- ubootQemuX86
- ubootQemuX86_64
- ubootTools
- ubootTools.man

`diffoscope` failures are unrelated: https://hydra.nixos.org/job/nixpkgs/unstable/diffoscope.x86_64-linux / https://github.com/NixOS/nixpkgs/issues/513346
