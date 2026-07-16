From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geographiclib: fix multi-output CMake import prefix
Date: Thu, 16 Jul 2026 14:23:52 +0000
Message-ID: <542288.rc3596278518@nixpkgs.nixlore.dev>
In-Reply-To: <542288.patch.683e8fa08bbd@nixpkgs.nixlore.dev>
References: <542288@nixpkgs.nixlore.dev> <542288.patch.683e8fa08bbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542288#discussion_r3596278518
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geographiclib/package.nix b/pkgs/by-name/ge/geographiclib/package.nix
> @@ -33,6 +32,35 @@ stdenv.mkDerivation (finalAttrs: {
>      (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
>    ];
>  
> +  passthru.tests.cmake-consumer = stdenv.mkDerivation {

I appreciate the (LLM) effort, but aren't the downstream packages on this repo enough to test that? I have never seen such a test in nixpkgs (my knowledge may not be exhaustive though).
