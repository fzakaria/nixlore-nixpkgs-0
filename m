From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aseprite: add darwin support
Date: Sat, 24 Jan 2026 00:35:51 +0000
Message-ID: <477632.rc2723288323@nixpkgs.nixlore.dev>
In-Reply-To: <477632.patch.2a86ebb0d220@nixpkgs.nixlore.dev>
References: <477632@nixpkgs.nixlore.dev> <477632.patch.2a86ebb0d220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477632#discussion_r2723288323
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/aseprite/package.nix b/pkgs/by-name/as/aseprite/package.nix
> @@ -108,10 +112,10 @@ clangStdenv.mkDerivation (finalAttrs: {
>      substituteInPlace src/ver/CMakeLists.txt \
>        --replace-fail '"1.x-dev"' '"${finalAttrs.version}"'
> 
> -    # Using substituteInPlace because no upstream patch for GCC 15 was found for this bundled library.
> -    substituteInPlace third_party/json11/json11.cpp \
> -      --replace-fail "#include <cmath>" "#include <cmath>
> -    #include <cstdint>"

Isn't this still needed?
