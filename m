From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: MinGW cross-compiler with useLLVM = true
Date: Fri, 03 Apr 2026 21:23:13 +0000
Message-ID: <506348.c4185255798@nixpkgs.nixlore.dev>
In-Reply-To: <506348@nixpkgs.nixlore.dev>
References: <506348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506348#issuecomment-4185255798
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if this is the no-libc compiler rt, we don't want it to depend on pthreads. (It either would do spinlocks or drop support for those entire.) The second with libc compiler-rt however can and should depend on pthreads.

This was the libc-compiler-rt. So what do you suggest should be the fix?? Because when I add windows.pthreads into build inputs when haveLibc is true and is mingw i get an infinite recursion.
