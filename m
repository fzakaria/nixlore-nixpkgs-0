From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.chromadb: 1.5.8 -> 1.5.9
Date: Wed, 03 Jun 2026 22:33:14 +0000
Message-ID: <526852.rc3352312711@nixpkgs.nixlore.dev>
In-Reply-To: <526852.patch.37535d44b1c3@nixpkgs.nixlore.dev>
References: <526852@nixpkgs.nixlore.dev> <526852.patch.37535d44b1c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526852#discussion_r3352312711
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

```suggestion
  pyproject = true;
  __structuredAttrs = true;
```
If you don't mind.
