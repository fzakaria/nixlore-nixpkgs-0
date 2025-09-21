From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.extractcode-7z: 21.5.31 -> 1.0.1
Date: Sun, 21 Sep 2025 19:06:00 +0000
Message-ID: <436792.rc2366352115@nixpkgs.nixlore.dev>
In-Reply-To: <436792.patch.1d56983cc12f@nixpkgs.nixlore.dev>
References: <436792@nixpkgs.nixlore.dev> <436792.patch.1d56983cc12f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436792#discussion_r2366352115
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/extractcode/7z.nix b/pkgs/development/python-modules/extractcode/7z.nix
> @@ -8,14 +8,14 @@
>  
>  buildPythonPackage rec {
>    pname = "extractcode-7z";
> -  version = "21.5.31";
> +  version = "1.0.1";

Looks odd, but apparently they restarted versioning when moving the repo. Some reverse deps are potentially failing, though.
