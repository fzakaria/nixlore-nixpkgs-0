From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.filterpy: 1.4.5-unstable-2022-08-23 -> 1.4.5
Date: Sun, 21 Sep 2025 19:00:55 +0000
Message-ID: <438760.rc2366350693@nixpkgs.nixlore.dev>
In-Reply-To: <438760.patch.cacae755c1f6@nixpkgs.nixlore.dev>
References: <438760@nixpkgs.nixlore.dev> <438760.patch.cacae755c1f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438760#discussion_r2366350693
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/filterpy/default.nix b/pkgs/development/python-modules/filterpy/default.nix
> @@ -12,7 +12,7 @@
>  
>  buildPythonPackage {
>    pname = "filterpy";
> -  version = "1.4.5-unstable-2022-08-23";
> +  version = "1.4.5";

That change seems wrong. Needs to be fixed in the update script.
