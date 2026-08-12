From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.openexr: init at 3.4.13
Date: Wed, 12 Aug 2026 15:08:31 +0000
Message-ID: <546021.rc3767663941@nixpkgs.nixlore.dev>
In-Reply-To: <546021.patch.092a66fa0093@nixpkgs.nixlore.dev>
References: <546021@nixpkgs.nixlore.dev> <546021.patch.092a66fa0093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546021#discussion_r3767663941
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openexr/default.nix b/pkgs/development/python-modules/openexr/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "openexr";
> +  version = pkgs.openexr.version;
> +  pyproject = true;
> +  __structuredAttrs = true;
> +
> +  src = pkgs.openexr.src;

```suggestion
  inherit (pkgs.openexr) version src;
  pyproject = true;
  __structuredAttrs = true;

```
