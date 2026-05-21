From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/92] vimPlugins.{BufOnly-vim, caw-vim, colorizer, Colour-Sampler-Pack, ...}: override license
Date: Thu, 21 May 2026 08:16:08 +0000
Message-ID: <522003.c4506156715@nixpkgs.nixlore.dev>
In-Reply-To: <522003@nixpkgs.nixlore.dev>
References: <522003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522003#issuecomment-4506156715
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [clang_complete](https://github.com/xavierd/clang_complete/blob/master/doc/clang_complete.txt) does have a bsd3 license but has part of code "which are covered by the LLVM license". I do know if that means it is covered by the LLVM exception or LLVM's license which is asl20 + LLVM exception.

@tomasriveral License text refers to these files: https://github.com/xavierd/clang_complete/blob/master/plugin/clang/cindex.py and https://github.com/xavierd/clang_complete/blob/master/plugin/clang/__init__.py from LLVM.

These two files carries the following preface:

```python
#                     The LLVM Compiler Infrastructure
#
# This file is distributed under the University of Illinois Open Source
# License. See LICENSE.TXT for details.
```

which is [`NCSA`](https://spdx.org/licenses/NCSA.html). LLVM before v8 was licensed under this license, and the LICENSE.txt should mean https://releases.llvm.org/7.0.0/LICENSE.TXT
