From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jart-jsoncpp: init at 0-unstable-2025-10-25
Date: Sat, 25 Oct 2025 01:12:21 +0000
Message-ID: <454770.rc2462321577@nixpkgs.nixlore.dev>
In-Reply-To: <454770.r3379313135@nixpkgs.nixlore.dev>
References: <454770@nixpkgs.nixlore.dev> <454770.r3379313135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454770#discussion_r2462321577
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jart-jsoncpp/double_conversion.patch b/pkgs/by-name/ja/jart-jsoncpp/double_conversion.patch
> @@ -0,0 +1,41 @@
> [...]
> +     )
> + endif()
> + 
> +-install(TARGETS json double-conversion
> ++install(TARGETS json
> +     ARCHIVE DESTINATION lib
> +     LIBRARY DESTINATION lib
> +     RUNTIME DESTINATION bin

This should use https://cmake.org/cmake/help/latest/module/GNUInstallDirs.html instead. Hopefully @jart will accept this upstream too.
