From: "dthelegend" <dthelegend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fira: correct references from 'bboxtype' to 'carrois'
Date: Sun, 14 Dec 2025 22:50:07 +0000
Message-ID: <470694.rc2617567587@nixpkgs.nixlore.dev>
In-Reply-To: <470694.rc2616960894@nixpkgs.nixlore.dev>
References: <470694@nixpkgs.nixlore.dev> <470694.rc2616960894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470694#discussion_r2617567587
X-GitHub-Login: dthelegend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fira-mono/package.nix b/pkgs/by-name/fi/fira-mono/package.nix
> @@ -9,7 +9,7 @@ stdenvNoCC.mkDerivation rec {
>    version = "3.2";
>  
>    src = fetchzip {
> -    url = "https://bboxtype.com/downloads/Fira/Fira_Mono_${
> +    url = "https://carrois.com/downloads/Fira/Fira_Mono_${
>        lib.replaceStrings [ "." ] [ "_" ] version
>      }.zip";
>      hash = "sha256-Ukc+K2sdSz+vUQFD8mmwJHZQ3N68oM4fk6YzGLwzAfQ=";

Yeah, it seems to be the same file (at least it builds on my system)
