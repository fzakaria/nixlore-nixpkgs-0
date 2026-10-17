From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/82] swift: 6.3.3 -> 6.4.0
Date: Sat, 17 Oct 2026 19:56:10 +0000
Message-ID: <574002.rc4304251662@nixpkgs.nixlore.dev>
In-Reply-To: <574002.patch.50a9fd52fa41@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev> <574002.patch.50a9fd52fa41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002#discussion_r4304251662
X-GitHub-Login: booxter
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

Since it's contributed to nixpkgs, should it be MIT?
