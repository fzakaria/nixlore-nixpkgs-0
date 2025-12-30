From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.feedparser: clean up
Date: Tue, 30 Dec 2025 00:37:25 +0000
Message-ID: <475185.rc2651996068@nixpkgs.nixlore.dev>
In-Reply-To: <475185.rc2651994108@nixpkgs.nixlore.dev>
References: <475185@nixpkgs.nixlore.dev> <475185.rc2651994108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475185#discussion_r2651996068
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/feedparser/default.nix b/pkgs/development/python-modules/feedparser/default.nix
> @@ -13,24 +13,28 @@ buildPythonPackage rec {
> [...]
> +  __darwinAllowLocalNetworking = true;
> +
>    disabled = pythonOlder "3.6";
>  
>    src = fetchPypi {
>      inherit pname version;
>      hash = "sha256-ZPds6Qrj6O9dHt4PjTtQzia8znHdiuXoKxzS1KX5Qig=";
>    };

probably. wasn't sure what the policy on changing things like this is...
