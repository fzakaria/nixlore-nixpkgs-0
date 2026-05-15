From: "lopter" <lopter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtwebengine: fix build on Darwin
Date: Fri, 15 May 2026 18:49:39 +0000
Message-ID: <515997.rc3250302899@nixpkgs.nixlore.dev>
In-Reply-To: <515997.rc3248150680@nixpkgs.nixlore.dev>
References: <515997@nixpkgs.nixlore.dev> <515997.rc3248150680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515997#discussion_r3250302899
X-GitHub-Login: lopter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine/clang-base-path-from-cmake-compiler.patch b/pkgs/development/libraries/qt-6/modules/qtwebengine/clang-base-path-from-cmake-compiler.patch
> @@ -0,0 +1,208 @@
> [...]
> +Date: Sat, 2 May 2026 22:22:55 +0000
> +Subject: [PATCH 2/2] CMake: source clang_base_path from CMake-detected
> + compiler dir
> +
> +The clang_base_path argument fed to Chromium's build system is used to
> +invoke ${clang_base_path}/bin/clang++ when compiling chromium sources.
> +Since 695dd68f8 ("Optionally build using rust"), it has been derived
> +from QWELibClang_LLVM_BIN_PATH, which in turn is computed by running

I did some renaming for clarity see https://github.com/lopter/qtwebengine/commit/e39888960fae11137593c1d05fab07dd4f03d840. This is why it's not showing up at the ref you pointed at.
