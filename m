From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Sat, 12 Sep 2026 00:09:16 +0000
Message-ID: <557896.rc3994337518@nixpkgs.nixlore.dev>
In-Reply-To: <557896.patch.be9fc8210149@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev> <557896.patch.be9fc8210149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#discussion_r3994337518
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/swift.section.md b/doc/languages-frameworks/swift.section.md
> @@ -11,47 +11,86 @@ nix-shell -p swift --run 'swiftc -' <<< 'print("Hello world!")'
> [...]
> +Note: On Darwin, the Swift stdlib has been removed from the SDK.
> +The Swift toolchain contains the stubs and modules required to build Swift applications with the following exceptions:
> +
> +- Swift Differentiation is shipped as a dylib in Nixpkgs because it is no longer shipped with the OS (as of macOS 26.4).
> +  This allows packages using Swift Differentiation to work regardless of OS version.
> +- The Span back-deployment dylib is shipped with the stdlib.
> +- This is expected because back-deployment dylibs are normally shipped with the toolchain.
> +- FoundationMacros is built and shipped as a dylib in `swiftPackages.swift-foundation` and included the toolchain.

nit: included *in* the toolchain
