From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/82] swift: 6.3.3 -> 6.4.0
Date: Sat, 17 Oct 2026 19:19:28 +0000
Message-ID: <574002.rc4304126335@nixpkgs.nixlore.dev>
In-Reply-To: <574002.patch.fa06b4b91bff@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev> <574002.patch.fa06b4b91bff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002#discussion_r4304126335
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/st/stdlib/package.nix b/pkgs/development/compilers/swift/by-name/st/stdlib/package.nix
> @@ -11,6 +12,7 @@ let
>    swiftPlatform = stdenv.hostPlatform.swift.platform;
>    libraryExtension = stdenv.hostPlatform.extensions.library;
>  
> +  enableLTO = lib.versions.majorMinor swift_release != "6.2";

A comment explaining that 6.2 == bootstrap could be useful.
