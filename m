From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] heroic{,-unwrapped}: 2.19.1 -> 2.20.0; gogdl: 1.2.0 -> 1.2.1; heroic-unwrapped.legendary: 0.20.39 -> 0.20.41
Date: Sat, 21 Feb 2026 12:52:25 +0000
Message-ID: <492615.rc2836158844@nixpkgs.nixlore.dev>
In-Reply-To: <492615@nixpkgs.nixlore.dev>
References: <492615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492615#discussion_r2836158844
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/legendary-gl/package.nix b/pkgs/by-name/le/legendary-gl/package.nix
> @@ -7,22 +7,22 @@
>  
>  python3Packages.buildPythonApplication {
>    pname = "legendary-gl"; # Name in pypi
> -  version = "0.20.34";
> +  version = "0.20.41";

`legendary-gl` doesn't need to be updated as it is a dependency for `rare`, we use `pkgs/by-name/he/heroic-unwrapped/legendary.nix`
