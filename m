From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.afdko: 4.0.2 -> 5.0.1
Date: Tue, 14 Apr 2026 22:18:18 +0000
Message-ID: <510112.rc3082818347@nixpkgs.nixlore.dev>
In-Reply-To: <510112.patch.7081881569af@nixpkgs.nixlore.dev>
References: <510112@nixpkgs.nixlore.dev> <510112.patch.7081881569af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510112#discussion_r3082818347
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/afdko/dont-fetch-third-party-libs.patch b/pkgs/development/python-modules/afdko/dont-fetch-third-party-libs.patch
> @@ -0,0 +1,12 @@
> [...]
> +index 2549e5f0..8835658f 100644
> +--- a/third_party/LibXml2/CMakeLists.txt
> ++++ b/third_party/LibXml2/CMakeLists.txt
> +@@ -12,6 +12,7 @@ FetchContent_Declare(LibXml2
> +         GIT_REPOSITORY https://gitlab.gnome.org/GNOME/libxml2.git
> +         GIT_TAG ${LIBXML2_TAG}
> +         EXCLUDE_FROM_ALL
> ++        ${fetch_content_args}

This should be upstreamed.
