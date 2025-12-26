From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bison: disable checks when using LLVM/clang
Date: Fri, 26 Dec 2025 02:07:33 +0000
Message-ID: <474153.rc2647396319@nixpkgs.nixlore.dev>
In-Reply-To: <474153.rc2647369745@nixpkgs.nixlore.dev>
References: <474153@nixpkgs.nixlore.dev> <474153.rc2647369745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474153#discussion_r2647396319
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bison/package.nix b/pkgs/by-name/bi/bison/package.nix
> @@ -14,7 +14,7 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "bison";
> -  version = "3.8.2";
> +  version = "3.8.2"; # Check if tests can be enabled on LLVM/Darwin again (#463659)

It's common practice to have an explanation and a link next to something which was changed for a specific reason. So both comments would take each take up a line above the `doInstallCheck` change. Having an explanation helps whoever looks at the file understand the context.

When a maintainer bumps a package, they should be checking certain things as well.
