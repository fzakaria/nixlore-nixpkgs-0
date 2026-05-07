From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages: add more vacuum-map-parser-*
Date: Thu, 07 May 2026 16:23:59 +0000
Message-ID: <485498.rc3203017409@nixpkgs.nixlore.dev>
In-Reply-To: <485498.patch.07624d4ff868@nixpkgs.nixlore.dev>
References: <485498@nixpkgs.nixlore.dev> <485498.patch.07624d4ff868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485498#discussion_r3203017409
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vacuum-map-parser-dreame/default.nix b/pkgs/development/python-modules/vacuum-map-parser-dreame/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "vacuum-map-parser-dreame";
> +  version = "0.1.3";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.11";
> +

```suggestion
```
We do not have such old versions anymore
