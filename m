From: "DaGenix" <DaGenix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rbdoom-3-bfg: Fix on Apple platforms
Date: Fri, 14 Aug 2026 02:02:21 +0000
Message-ID: <465115.rc3780473463@nixpkgs.nixlore.dev>
In-Reply-To: <465115.rc3779222695@nixpkgs.nixlore.dev>
References: <465115@nixpkgs.nixlore.dev> <465115.rc3779222695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465115#discussion_r3780473463
X-GitHub-Login: DaGenix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rb/rbdoom-3-bfg/package.nix b/pkgs/by-name/rb/rbdoom-3-bfg/package.nix
> @@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
>    };
>  
>    postPatch = ''
> -    substituteInPlace neo/extern/nvrhi/tools/shaderCompiler/CMakeLists.txt \
> +    substituteInPlace neo/extern/ShaderMake/CMakeLists.txt \
>        --replace "AppleClang" "Clang"

Updated!
