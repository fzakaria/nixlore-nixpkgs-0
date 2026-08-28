From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] treewide: remove some superfluous definitions of CMAKE_BUILD_TYPE (just the trivial CMAKE_BUILD_TYPE=Release case)
Date: Fri, 28 Aug 2026 18:58:15 +0000
Message-ID: <557230.rc3883246899@nixpkgs.nixlore.dev>
In-Reply-To: <557230.r5054115631@nixpkgs.nixlore.dev>
References: <557230@nixpkgs.nixlore.dev> <557230.r5054115631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557230#discussion_r3883246899
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/real-ladybug/default.nix b/pkgs/development/python-modules/real-ladybug/default.nix
> @@ -49,7 +49,6 @@ buildPythonPackage (finalAttrs: {
>  
>    preBuild = ''
>      cmake -S ../.. -B ../../cmake-build -G Ninja \
> -      -DCMAKE_BUILD_TYPE=Release \

same thing again.... AAAAA why do people do this.
Not actually a trivial usage.
