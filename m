From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygo: 0.41.1 -> 0.42.0
Date: Wed, 02 Sep 2026 18:11:16 +0000
Message-ID: <559061.rc3917213486@nixpkgs.nixlore.dev>
In-Reply-To: <559061.patch.7e9986f1e056@nixpkgs.nixlore.dev>
References: <559061@nixpkgs.nixlore.dev> <559061.patch.7e9986f1e056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559061#discussion_r3917213486
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tinygo/package.nix b/pkgs/by-name/ti/tinygo/package.nix
> @@ -55,10 +55,10 @@ buildGoModule (finalAttrs: {
> [...]
>    };
>  
> -  vendorHash = "sha256-OO8o/s71jZIypfYZCLT6jwUPyQJ89AKg3DfzTrbrD/A=";
> +  vendorHash = "sha256-GkFyLorvYJ6pr1eNqV7AodilnJxitncnaaZDEav6jCo=";
>  
>    patches = [
> -    ./0001-GNUmakefile.patch
> +    ./0002-Makefiles.patch

[very nit] 0002 as the lone patch is a little weird, maybe rename this back to 0001 or to remove the number? but entirely up to you, this is very much a nitpick.
