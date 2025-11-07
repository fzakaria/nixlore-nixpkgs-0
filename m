From: "aware70" <aware70@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supercell-wx: 0.4.9 -> 0.5.3
Date: Fri, 07 Nov 2025 23:01:14 +0000
Message-ID: <454201.rc2505793871@nixpkgs.nixlore.dev>
In-Reply-To: <454201.patch.84c49e758cd3@nixpkgs.nixlore.dev>
References: <454201@nixpkgs.nixlore.dev> <454201.patch.84c49e758cd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454201#discussion_r2505793871
X-GitHub-Login: aware70
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/supercell-wx/patches/use-find-package.patch b/pkgs/by-name/su/supercell-wx/patches/use-find-package.patch
> @@ -1,65 +1,63 @@
> [...]
> - set(CMAKE_CXX_STANDARD_REQUIRED ON)
> +@@ -13,14 +13,15 @@ set(CMAKE_CXX_STANDARD_REQUIRED ON)
> + 
> + OPTION(SCWX_DISABLE_CONSOLE "Disables the Windows console in release mode" ON)
>   
>  -find_package(Boost)
> -+find_package(Boost REQUIRED COMPONENTS json timer)
> ++find_package(Boost REQUIRED COMPONENTS json timer

Missing a closing `)` here.
