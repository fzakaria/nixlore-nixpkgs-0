From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.{langchain,langgraph}-*: updates and build fixes
Date: Wed, 19 Nov 2025 20:35:32 +0000
Message-ID: <461021.rc2543492521@nixpkgs.nixlore.dev>
In-Reply-To: <461021.rc2540233833@nixpkgs.nixlore.dev>
References: <461021@nixpkgs.nixlore.dev> <461021.rc2540233833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461021#discussion_r2543492521
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langchain-classic/default.nix b/pkgs/development/python-modules/langchain-classic/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +  build-system = [ hatchling ];
> +
> +  pythonRelaxDeps = [
> +    # Each component release requests the exact latest core.
> +    "langchain-core"
> +  ];
> +
> +  propagatedBuildInputs = [

It is effectively unmaintained and the author was recently removed as a maintainer in nixpkgs.
