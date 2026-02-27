From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mathutils: 3.3.0 -> 5.1.0
Date: Fri, 27 Feb 2026 10:57:29 +0000
Message-ID: <494180.rc2863751987@nixpkgs.nixlore.dev>
In-Reply-To: <494180.rc2863403338@nixpkgs.nixlore.dev>
References: <494180@nixpkgs.nixlore.dev> <494180.rc2863403338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494180#discussion_r2863751987
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mathutils/default.nix b/pkgs/development/python-modules/mathutils/default.nix
> @@ -1,28 +1,31 @@
> [...]
>  
> -  src = fetchFromGitLab {
> -    owner = "ideasman42";
> -    repo = "blender-mathutils";
> -    rev = "d63d623a9e580a567eb6acb7dbed7cad0e4f8c28";
> -    hash = "sha256-c28kt2ADw4wHNLN0CBPcJU/kqm6g679QRaICk4WwaBc=";
> +  # No tags on GitLab
> +  src = fetchPypi {

AFAIK, this is what we do when tags are not available on the source forge.
Otherwise, updating the package is annoying an cannot be automated.
