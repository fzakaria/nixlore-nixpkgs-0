From: "samueldr-at-cyberus" <samueldr-at-cyberus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using `kernelModuleMakeFlags` breaks use of `NIX_CFLAGS_COMPILE`
Date: Thu, 29 Jan 2026 14:19:06 +0000
Message-ID: <484935.c3817985965@nixpkgs.nixlore.dev>
In-Reply-To: <484935@nixpkgs.nixlore.dev>
References: <484935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484935#issuecomment-3817985965
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the kernel's build system gives us plenty of ways to override flags without going behind its back

When considering the kernel build itself, that is totally fair.

With that said, I haven't taken the time to look deeply, but does that apply to using the `make -C $KDIR M=$PWD` out-of-tree modules build tooling? Especially thinking about how it has to compose on top of the flags that were used for the particular kernel build.
