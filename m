From: "gamma3591" <gamma3591@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygo: 0.41.1 -> 0.42.0
Date: Thu, 03 Sep 2026 09:05:47 +0000
Message-ID: <559061.rc3922890510@nixpkgs.nixlore.dev>
In-Reply-To: <559061.rc3917213486@nixpkgs.nixlore.dev>
References: <559061@nixpkgs.nixlore.dev> <559061.rc3917213486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559061#discussion_r3922890510
X-GitHub-Login: gamma3591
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

Agree on this nitpick, it probably made sense in my mind when I changed the file name, but it doesn't now, so I removed the numbers
