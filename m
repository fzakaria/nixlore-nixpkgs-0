From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.censys: refactor
Date: Wed, 13 Aug 2025 02:33:58 +0000
Message-ID: <433233.rc2271927926@nixpkgs.nixlore.dev>
In-Reply-To: <433233.patch.280ea773edd4@nixpkgs.nixlore.dev>
References: <433233@nixpkgs.nixlore.dev> <433233.patch.280ea773edd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433233#discussion_r2271927926
X-GitHub-Login: Sigmanificient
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

There is a discussion about this in #426616, can you take a look at it?
