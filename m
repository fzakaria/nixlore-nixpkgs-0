From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] cp2k: 2025.1 -> 2025.2, switch to CMake build
Date: Fri, 08 Aug 2025 08:07:24 +0000
Message-ID: <429106.rc2262240193@nixpkgs.nixlore.dev>
In-Reply-To: <429106.patch.734dae1f8b77@nixpkgs.nixlore.dev>
References: <429106@nixpkgs.nixlore.dev> <429106.patch.734dae1f8b77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429106#discussion_r2262240193
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mctc-lib/cmake.patch b/pkgs/by-name/mc/mctc-lib/cmake.patch
> @@ -0,0 +1,29 @@
> [...]
> +index 84c3498c..2da50191 100644
> +--- a/config/template.pc
> ++++ b/config/template.pc
> +@@ -1,6 +1,6 @@
> +-prefix=@CMAKE_INSTALL_PREFIX@
> +-libdir=${prefix}/@CMAKE_INSTALL_LIBDIR@
> +-includedir=${prefix}/@CMAKE_INSTALL_INCLUDEDIR@
> ++refix=@CMAKE_INSTALL_PREFIX@

```suggestion
+prefix=@CMAKE_INSTALL_PREFIX@
```
