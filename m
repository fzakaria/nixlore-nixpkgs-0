From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shader-slang: fix LLVM build
Date: Tue, 26 Aug 2025 17:24:51 +0000
Message-ID: <436961.c3225076392@nixpkgs.nixlore.dev>
In-Reply-To: <436961@nixpkgs.nixlore.dev>
References: <436961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436961#issuecomment-3225076392
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK never mind, I was incorrect; I asked Yong and he said:

> Slang-llvm also provides the clang-llvm backend to generate code from c++ source without going through a system c++ compiler.

So it seems like slang-llvm is indeed not meant to be used by libslang or slangc, but the intention is that others can link against `lib/libslang-llvm.so` if they want.

@niklaskorz I don't see `lib/libslang-llvm.so` in the `shader-slang-llvm` package when I build it though; do you know why?
