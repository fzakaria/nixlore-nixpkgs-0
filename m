From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grenedalf: 0.6.2 -> 0.6.3, fix build
Date: Thu, 12 Feb 2026 22:01:40 +0000
Message-ID: <489523.rc2801268822@nixpkgs.nixlore.dev>
In-Reply-To: <489523@nixpkgs.nixlore.dev>
References: <489523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489523#discussion_r2801268822
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grenedalf/fix-cmake-version.patch b/pkgs/by-name/gr/grenedalf/fix-cmake-version.patch
> @@ -0,0 +1,13 @@
> [...]
> +index b31098c..b110780 100644
> +--- a/CMakeLists.txt
> ++++ b/CMakeLists.txt
> +@@ -23,7 +23,7 @@
> + #   CMake Init
> + # --------------------------------------------------------------------------------------------------
> + 
> +-cmake_minimum_required (VERSION 2.8.12 FATAL_ERROR)

This can be a line of substituteInPlace, way easier to maintain than a separate patch.
