From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yaml-cpp: 0.8.0 -> 0.9.0
Date: Sun, 06 Sep 2026 18:59:37 +0000
Message-ID: <560590.rc3944947974@nixpkgs.nixlore.dev>
In-Reply-To: <560590.rc3944944312@nixpkgs.nixlore.dev>
References: <560590@nixpkgs.nixlore.dev> <560590.rc3944944312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560590#discussion_r3944947974
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yaml-cpp/package.nix b/pkgs/by-name/ya/yaml-cpp/package.nix
> @@ -2,53 +2,36 @@
> [...]
>      cmake
>    ];
>  
>    cmakeFlags = [
> -    "-DYAML_CPP_BUILD_TOOLS=false"
> +    (lib.cmakeBool "YAML_CPP_BUILD_TOOLS" false)
>      (lib.cmakeBool "YAML_BUILD_SHARED_LIBS" (!static))
> -    "-DINSTALL_GTEST=false"

Yes, see https://github.com/NixOS/nixpkgs/pull/560590#discussion_r3944852743.
