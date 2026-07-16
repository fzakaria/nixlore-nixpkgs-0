From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geographiclib: fix multi-output CMake import prefix
Date: Thu, 16 Jul 2026 16:21:49 +0000
Message-ID: <542288.rc3597166515@nixpkgs.nixlore.dev>
In-Reply-To: <542288.rc3596278518@nixpkgs.nixlore.dev>
References: <542288@nixpkgs.nixlore.dev> <542288.rc3596278518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542288#discussion_r3597166515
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

> What do you think about `testers.hasCmakeConfigModules` instead ?

why not? 

But please don't rely too much on my opinion here. I'm not the most familiar with the cmake ecosystem. If you feel more comfortable keeping that test, I'm ok with that.
