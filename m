From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bison: disable checks when using LLVM/clang
Date: Fri, 26 Dec 2025 01:27:41 +0000
Message-ID: <474153.rc2647369745@nixpkgs.nixlore.dev>
In-Reply-To: <474153.patch.5ea0f735fcd6@nixpkgs.nixlore.dev>
References: <474153@nixpkgs.nixlore.dev> <474153.patch.5ea0f735fcd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474153#discussion_r2647369745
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

I would move this to be with `doInstallCheck`.
