From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-rest-polymorphic: 0.1.10 -> 0.1.9
Date: Sun, 21 Sep 2025 19:08:01 +0000
Message-ID: <436578.rc2366352788@nixpkgs.nixlore.dev>
In-Reply-To: <436578.patch.f342b2d28dd5@nixpkgs.nixlore.dev>
References: <436578@nixpkgs.nixlore.dev> <436578.patch.f342b2d28dd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436578#discussion_r2366352788
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-rest-polymorphic/default.nix b/pkgs/development/python-modules/django-rest-polymorphic/default.nix
> @@ -13,7 +13,7 @@
>  
>  buildPythonPackage {
>    pname = "django-rest-polymorphic";
> -  version = "0.1.10";
> +  version = "0.1.9";

0.1.10 is correct, but there is no tag, so the update script is confused.

In any case the update script should then turn this into `0.1.9-unstable-YYYY-MM-DD` instead.
