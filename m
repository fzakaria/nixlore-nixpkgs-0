From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] swiftPackages.*: build with the default LLVM version
Date: Tue, 02 Sep 2025 05:30:39 +0000
Message-ID: <439408.rc2314950061@nixpkgs.nixlore.dev>
In-Reply-To: <439408.patch.997d97b1097e@nixpkgs.nixlore.dev>
References: <439408@nixpkgs.nixlore.dev> <439408.patch.997d97b1097e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439408#discussion_r2314950061
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/default.nix b/pkgs/development/compilers/swift/default.nix
> @@ -1,43 +1,21 @@
> [...]
> -    #
> -    # The following selects the correct Clang version, matching the version
> -    # used in Swift.
> -    inherit (swiftLlvmPackages) clang;
> -
> -    # Overrides that create a useful environment for swift packages, allowing
> -    # packaging with `swiftPackages.callPackage`.
> -    inherit (clang) bintools;

i suppose removing these are also breaking changes, though i see no in-tree usage of them
