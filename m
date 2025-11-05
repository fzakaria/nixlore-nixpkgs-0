From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxguitar: build from source, add darwin support, update to 2.0.1
Date: Wed, 05 Nov 2025 12:50:34 +0000
Message-ID: <458083.rc2494341202@nixpkgs.nixlore.dev>
In-Reply-To: <458083@nixpkgs.nixlore.dev>
References: <458083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458083#discussion_r2494341202
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuxguitar/fix-audiounit-makefile.patch b/pkgs/by-name/tu/tuxguitar/fix-audiounit-makefile.patch
> @@ -4,7 +4,7 @@ index 9c4768e..901d11c 100644
>  +++ b/desktop/TuxGuitar-AudioUnit/jni/Makefile
>  @@ -1,4 +1,4 @@
>  -CXX = g++
> -+CXX ?= c++
> ++CXX ?= g++

Fantastic.
