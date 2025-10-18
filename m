From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] legendary-gl: move to by-name, modernize
Date: Sat, 18 Oct 2025 23:21:16 +0000
Message-ID: <451006.rc2442681602@nixpkgs.nixlore.dev>
In-Reply-To: <451006.rc2442672499@nixpkgs.nixlore.dev>
References: <451006@nixpkgs.nixlore.dev> <451006.rc2442672499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451006#discussion_r2442681602
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/legendary-gl/package.nix b/pkgs/by-name/le/legendary-gl/package.nix
> @@ -2,13 +2,10 @@
> [...]
> +  python3Packages,
>  }:
>  
> -buildPythonApplication {
> +python3Packages.buildPythonApplication {
>    pname = "legendary-gl"; # Name in pypi
>    version = "0.20.34";
>    format = "setuptools";

Changes done, please let me know if I forgot something.
