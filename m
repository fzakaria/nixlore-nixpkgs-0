From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skillspector,python3Packages.skillspector: init at 2.10.0
Date: Sat, 15 Aug 2026 16:02:30 +0000
Message-ID: <542554.rc3789715999@nixpkgs.nixlore.dev>
In-Reply-To: <542554.patch.dc892d22e03b@nixpkgs.nixlore.dev>
References: <542554@nixpkgs.nixlore.dev> <542554.patch.dc892d22e03b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542554#discussion_r3789715999
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skillspector/default.nix b/pkgs/development/python-modules/skillspector/default.nix
> @@ -0,0 +1,162 @@
> [...]
> +buildPythonPackage (finalAttrs: {
> +  pname = "skillspector";
> +  version = "2.9.3";
> +  pyproject = true;
> +  __structuredAttrs = true;
> +
> +  disabled = pythonOlder "3.12";
> +

```suggestion
```
that is a bit old
