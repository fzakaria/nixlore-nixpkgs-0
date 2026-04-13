From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] music-assistant: 2.7.11 -> 2.8.4
Date: Mon, 13 Apr 2026 19:15:04 +0000
Message-ID: <503933.rc3075242527@nixpkgs.nixlore.dev>
In-Reply-To: <503933.rc3070934090@nixpkgs.nixlore.dev>
References: <503933@nixpkgs.nixlore.dev> <503933.rc3070934090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503933#discussion_r3075242527
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
> @@ -32,16 +32,20 @@ let
> [...]
> +
> +assert
> +  (lib.elem "ariacast" providers) -> throw "music-assistant: ariacast has not been packaged, yet.";
> +
>  python.pkgs.buildPythonApplication rec {
>    pname = "music-assistant";
> -  version = "2.7.11";
> +  version = "2.8.3";

and we got 2.8.4 by now 🥴 

https://github.com/music-assistant/server/releases/tag/2.8.4
