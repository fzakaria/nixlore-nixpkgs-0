From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/82] swift: 6.3.3 -> 6.4.0
Date: Sat, 17 Oct 2026 22:57:41 +0000
Message-ID: <574002.rc4304869627@nixpkgs.nixlore.dev>
In-Reply-To: <574002.rc4304251662@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev> <574002.rc4304251662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002#discussion_r4304869627
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.4/0001-Read-C-and-C-stdlib-flags-from-the-wrapped-compiler.patch b/pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.4/0001-Read-C-and-C-stdlib-flags-from-the-wrapped-compiler.patch
> @@ -0,0 +1,172 @@
> [...]
> +
> +diff --git a/include/swift/Nixpkgs/NixCC.h b/include/swift/Nixpkgs/NixCC.h
> +new file mode 100644
> +index 00000000000..52add69f848
> +--- /dev/null
> ++++ b/include/swift/Nixpkgs/NixCC.h
> +@@ -0,0 +1,85 @@
> ++// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

I usually go with the license used by upstream. According to the [comment][1] about licensing at the end of the the Nixpkgs repo README, that should be okay.

> [!Note]
> MIT license does not apply to the packages built by Nixpkgs, merely to the files in this repository (the Nix expressions, build scripts, NixOS modules, etc.). It also might not apply to patches included in Nixpkgs, which may be derivative works of the packages to which they apply. The aforementioned artifacts are all covered by the licenses of the respective packages.

[1]: https://github.com/NixOS/nixpkgs/blob/50e858825dda8c0293d9dcae4af90456da5c26f2/README.md?plain=1#L81-L84
