From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grenedalf: 0.6.2 -> 0.6.3, fix build
Date: Fri, 13 Feb 2026 00:42:20 +0000
Message-ID: <489523.rc2801728717@nixpkgs.nixlore.dev>
In-Reply-To: <489523.rc2801266804@nixpkgs.nixlore.dev>
References: <489523@nixpkgs.nixlore.dev> <489523.rc2801266804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489523#discussion_r2801728717
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grenedalf/fix-genesis-cmake.patch b/pkgs/by-name/gr/grenedalf/fix-genesis-cmake.patch
> @@ -0,0 +1,16 @@
> [...]
> +--- a/libs/genesis/lib/genesis/CMakeLists.txt
> ++++ b/libs/genesis/lib/genesis/CMakeLists.txt
> +@@ -66,11 +66,6 @@ if(${CMAKE_VERSION} VERSION_GREATER "3.9.0")
> +     endif()
> + endif()
> + 
> +-# Add htslib as a dependency, so that CMake realizes that it has to be built.
> +-IF(GENESIS_USE_HTSLIB)

Maybe github search is buggy again, I can't even find where is the htslib target defined.
