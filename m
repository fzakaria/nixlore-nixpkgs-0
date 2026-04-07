From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutterPackages: refactor
Date: Tue, 07 Apr 2026 22:55:20 +0000
Message-ID: <500309.rc3048295127@nixpkgs.nixlore.dev>
In-Reply-To: <500309.rc3047801054@nixpkgs.nixlore.dev>
References: <500309@nixpkgs.nixlore.dev> <500309.rc3047801054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500309#discussion_r3048295127
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/scope.nix b/pkgs/development/compilers/flutter/scope.nix
> @@ -0,0 +1,105 @@
> [...]
> +  self:
> +  versionData
> +  // {
> +    inherit supportedTargetFlutterPlatforms;
> +
> +    constants = self.callPackage ./constants.nix { };
> +
> +    depot_tools = fetchgit {

The pyproject.toml file here is meaningless. It's a bunch of scripts, and only a few are used here; many others probably won't work directly.
