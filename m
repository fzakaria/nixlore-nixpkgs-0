From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ayu-theme-gtk: fix version scheme
Date: Fri, 21 Aug 2026 06:40:17 +0000
Message-ID: <542402.rc3827915003@nixpkgs.nixlore.dev>
In-Reply-To: <542402.rc3651419491@nixpkgs.nixlore.dev>
References: <542402@nixpkgs.nixlore.dev> <542402.rc3651419491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542402#discussion_r3827915003
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ay/ayu-theme-gtk/package.nix b/pkgs/by-name/ay/ayu-theme-gtk/package.nix
> @@ -15,7 +15,7 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "ayu-theme-gtk";
> -  version = "unstable-2017-05-12";
> +  version = "0-unstable-2017-05-12";

Disagreeing for a different reason. 
Those tags come from a different project, which this one is based on.
