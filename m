From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using `kernelModuleMakeFlags` breaks use of `NIX_CFLAGS_COMPILE`
Date: Thu, 29 Jan 2026 11:35:36 +0000
Message-ID: <484935.c3817101793@nixpkgs.nixlore.dev>
In-Reply-To: <484935@nixpkgs.nixlore.dev>
References: <484935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484935#issuecomment-3817101793
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For consistency, we should set CXX to the unwrapped compiler as well.

👍 

> I also wonder whether there is any usecase for `NIX_CFLAGS_COMPILE` for kernel compilation besides disabling warnings.

Doubt it, because the kernel's build system gives us plenty of ways to override flags without going behind its back.  `NIX_CFLAGS_COMPILE` should be a last resort for build systems that don't.
