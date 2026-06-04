From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.chromadb: 1.5.8 -> 1.5.9
Date: Thu, 04 Jun 2026 08:32:21 +0000
Message-ID: <526852.rc3354603349@nixpkgs.nixlore.dev>
In-Reply-To: <526852.rc3352312711@nixpkgs.nixlore.dev>
References: <526852@nixpkgs.nixlore.dev> <526852.rc3352312711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526852#discussion_r3354603349
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chromadb/default.nix b/pkgs/development/python-modules/chromadb/default.nix
> @@ -68,19 +68,19 @@
>  
>  buildPythonPackage (finalAttrs: {
>    pname = "chromadb";
> -  version = "1.5.8";
> +  version = "1.5.9";
>    pyproject = true;

It's now mandatory for all new packages.
I think https://github.com/NixOS/nixpkgs/issues/205690 is a good concentration of context.
