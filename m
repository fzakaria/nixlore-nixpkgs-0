From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] swift: 6.2.4 -> 6.3.3
Date: Sun, 04 Oct 2026 22:25:05 +0000
Message-ID: <565702.rc4179596732@nixpkgs.nixlore.dev>
In-Reply-To: <565702.patch.161ba1a623f9@nixpkgs.nixlore.dev>
References: <565702@nixpkgs.nixlore.dev> <565702.patch.161ba1a623f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565702#discussion_r4179596732
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-docc/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-docc/package.nix
> @@ -21,10 +22,16 @@ stdenv.mkDerivation (finalAttrs: {
>      inherit (swift_sources.swift-docc) hash;
>    };
>  
> +  patches = [
> +    # The DocCHTMLTests tests crash due to libxml2 thread safety issues.
> +    # See: https://github.com/swiftlang/swift-docc/pull/1606 (but ot doesn’t fix the issue on 6.3, unfortunately).

nit: `ot` -> `it`
