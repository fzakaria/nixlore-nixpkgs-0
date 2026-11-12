From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] xtb/Grimme updates
Date: Thu, 12 Nov 2026 12:25:08 +0000
Message-ID: <585531.rc4550388087@nixpkgs.nixlore.dev>
In-Reply-To: <585531.patch.9ef991d979f8@nixpkgs.nixlore.dev>
References: <585531@nixpkgs.nixlore.dev> <585531.patch.9ef991d979f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585531#discussion_r4550388087
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/chemistry/tblite/default.nix b/pkgs/development/libraries/science/chemistry/tblite/default.nix
> @@ -29,39 +35,30 @@ assert (
> [...]
> +    hash = "sha256-mB083d8mGdDznIh1kTfiJ+yEeRbYScV3UWuAOsSdygg=";
>    };
>  
>    patches = [
> -    ./0001-fix-multicharge-dep-needed-for-static-compilation.patch
> -
> -    # Fix wrong paths in pkg-config file
> -    ./pkgconfig.patch

patches need to be remove in git?
