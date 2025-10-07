From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kernel: fix clang builds
Date: Tue, 07 Oct 2025 16:52:54 +0000
Message-ID: <449516.c3377738533@nixpkgs.nixlore.dev>
In-Reply-To: <449516@nixpkgs.nixlore.dev>
References: <449516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449516#issuecomment-3377738533
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, we just noticed this still does not work. `llvmPackages.stdenv.cc.bintools.bintools` is ld, but for some of the kernel options that users enabling LLVM want we need this to be lld
