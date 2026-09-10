From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.davey package init 0.1.5
Date: Thu, 10 Sep 2026 11:36:17 +0000
Message-ID: <507646.rc3978623180@nixpkgs.nixlore.dev>
In-Reply-To: <507646.patch.004b9fc66349@nixpkgs.nixlore.dev>
References: <507646@nixpkgs.nixlore.dev> <507646.patch.004b9fc66349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507646#discussion_r3978623180
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/davey/default.nix b/pkgs/development/python-modules/davey/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +}:
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "davey";
> +  version = "0.1.5";
> +  pyproject = true;
> +
> +

```suggestion
```
see lint check
