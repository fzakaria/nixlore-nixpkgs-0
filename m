From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jart-jsoncpp: init at 0-unstable-2025-10-25
Date: Sat, 25 Oct 2025 01:10:56 +0000
Message-ID: <454770.rc2462320971@nixpkgs.nixlore.dev>
In-Reply-To: <454770.r3379313135@nixpkgs.nixlore.dev>
References: <454770@nixpkgs.nixlore.dev> <454770.r3379313135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454770#discussion_r2462320971
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jart-jsoncpp/double_conversion.patch b/pkgs/by-name/ja/jart-jsoncpp/double_conversion.patch
> @@ -0,0 +1,41 @@
> [...]
> +-    double-conversion/double-to-string.cc
> +-    double-conversion/fast-dtoa.cc
> +-    double-conversion/fixed-dtoa.cc
> +-    double-conversion/string-to-double.cc
> +-    double-conversion/strtod.cc
> +-)
> +-target_include_directories(double-conversion PUBLIC ${CMAKE_CURRENT_SOURCE_DIR})
> ++find_package(double-conversion CONFIG REQUIRED)

@jart It would be oh-so-nice if you could put the vendoring behind a flag (don't care what the flag default is), so we didn't need such a patch
