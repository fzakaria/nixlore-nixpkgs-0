From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lean4: pin cmake deps via cmake-content.json; add updateScript
Date: Thu, 02 Jul 2026 13:35:45 +0000
Message-ID: <537536.rc3513439881@nixpkgs.nixlore.dev>
In-Reply-To: <537536.r4617958755@nixpkgs.nixlore.dev>
References: <537536@nixpkgs.nixlore.dev> <537536.r4617958755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537536#discussion_r3513439881
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cmake/build-cmake-package.nix b/pkgs/build-support/cmake/build-cmake-package.nix
> @@ -0,0 +1,322 @@
> [...]
> +
> +        buildPhase = ''
> +          runHook preBuild
> +
> +          mkdir -p build
> +          cd build
> +
> +          cmakeFlagsArray=( ${escapeShellArgs userCmakeFlags} )

...is this just mimicking `__structuredAttrs`? :)
