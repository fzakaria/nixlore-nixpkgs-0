From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.chromadb: 1.5.8 -> 1.5.9
Date: Thu, 04 Jun 2026 02:43:21 +0000
Message-ID: <526852.rc3353100381@nixpkgs.nixlore.dev>
In-Reply-To: <526852.rc3352312711@nixpkgs.nixlore.dev>
References: <526852@nixpkgs.nixlore.dev> <526852.rc3352312711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526852#discussion_r3353100381
X-GitHub-Login: sarahec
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

Done. Out of curiosity, is there a tracking bug or other explanation for the migration to `__structuredAttrs`?
