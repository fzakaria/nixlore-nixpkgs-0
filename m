From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.color-matcher: init at 0.6.0
Date: Mon, 25 Aug 2025 15:13:35 +0000
Message-ID: <436461.rc2298394713@nixpkgs.nixlore.dev>
In-Reply-To: <436461.rc2296675108@nixpkgs.nixlore.dev>
References: <436461@nixpkgs.nixlore.dev> <436461.rc2296675108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436461#discussion_r2298394713
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/color-matcher/default.nix b/pkgs/development/python-modules/color-matcher/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +buildPythonPackage {
> +  inherit pname version;
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-e6igB4LD5eWTHdp7H7nFcqzoLeDGyXZUQyt8/gqnSEM=";
> +  };

I agree in principle, however there's no tag for 0.6.0 on the repo and the tests seem broken on upstream. Also, several tests require the internet to download test data.
