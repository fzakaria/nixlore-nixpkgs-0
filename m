From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] zlib: build with cmake
Date: Sat, 05 Dec 2026 21:46:14 +0000
Message-ID: <597588.c7445987005@nixpkgs.nixlore.dev>
In-Reply-To: <597588@nixpkgs.nixlore.dev>
References: <597588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597588#issuecomment-7445987005
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doing a quick build at the moment of `pkgsCross.mingw-ucrt-aarch64.zlib` which is the package where I run into the most related problems for building as that environment uses LLVM but the Windows mingw zlib build script is pretty adamant about using gcc for Windows builds.

Building it on an aarch64-darwin host the build fails during an early version of the native Perl build. The x86_64-linux build is still in flight.
