From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.censys: refactor
Date: Wed, 13 Aug 2025 22:33:25 +0000
Message-ID: <433233.rc2274783449@nixpkgs.nixlore.dev>
In-Reply-To: <433233.rc2271927926@nixpkgs.nixlore.dev>
References: <433233@nixpkgs.nixlore.dev> <433233.rc2271927926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433233#discussion_r2274783449
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/censys/default.nix b/pkgs/development/python-modules/censys/default.nix
> @@ -15,14 +15,15 @@
> [...]
>  
>  buildPythonPackage rec {
>    pname = "censys";
>    version = "2.2.18";
>    pyproject = true;
>  
> -  disabled = pythonOlder "3.7";
> +  disabled = pythonOlder "3.8";

This topic comes up every now and then. Till there is an agreement on https://github.com/NixOS/nixpkgs/pull/426616 I will keep it to follow the guidelines.
