From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambu-studio: 02.05.00.67 -> 02.08.00.50
Date: Tue, 07 Jul 2026 08:30:38 +0000
Message-ID: <518218.rc3534825058@nixpkgs.nixlore.dev>
In-Reply-To: <518218@nixpkgs.nixlore.dev>
References: <518218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518218#discussion_r3534825058
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bambu-studio/patches/hpdf-include.patch b/pkgs/by-name/ba/bambu-studio/patches/hpdf-include.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/src/slic3r/GUI/Overview/AssemblyStepsUtils.cpp
> ++++ b/src/slic3r/GUI/Overview/AssemblyStepsUtils.cpp
> +@@ -32,7 +32,7 @@
> + #include <boost/algorithm/string/predicate.hpp>
> + #include <boost/algorithm/string/trim.hpp>
> +
> +-#include <hpdf/hpdf.h>
> ++#include <hpdf.h>

This can be `substituteInPlace` instead.
