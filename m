From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.censys: refactor
Date: Thu, 14 Aug 2025 05:54:11 +0000
Message-ID: <433233.rc2275557763@nixpkgs.nixlore.dev>
In-Reply-To: <433233.rc2271927926@nixpkgs.nixlore.dev>
References: <433233@nixpkgs.nixlore.dev> <433233.rc2271927926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433233#discussion_r2275557763
X-GitHub-Login: wolfgangwalther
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

> Till there is an agreement on #426616 I will keep it to follow the guidelines.

Nobody in that issue argued otherwise, so there is agreement, at least right now. If you have a different opinion *please* post there.

Also: could you point me at these guidelines? I can't find a guideline about `disabled`.
