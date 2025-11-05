From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kernel: fix clang builds
Date: Wed, 05 Nov 2025 12:35:07 +0000
Message-ID: <449516.c3490978453@nixpkgs.nixlore.dev>
In-Reply-To: <449516@nixpkgs.nixlore.dev>
References: <449516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449516#issuecomment-3490978453
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that's correct. pkgsLLVM is cross.  I think there might be plans to have a way to do native LLVM builds, that we're not there yet.  Until that point, I don't see any reason to add a special way to do a native LLVM build of only the kernel.  Kernel cross compilation is very well supported, so there shouldn't be issues with using a different toolchain as HOSTCC.
