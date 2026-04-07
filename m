From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutterPackages: refactor
Date: Tue, 07 Apr 2026 22:47:45 +0000
Message-ID: <500309.rc3048274104@nixpkgs.nixlore.dev>
In-Reply-To: <500309.rc3047788286@nixpkgs.nixlore.dev>
References: <500309@nixpkgs.nixlore.dev> <500309.rc3047788286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500309#discussion_r3048274104
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/scope.nix b/pkgs/development/compilers/flutter/scope.nix
> @@ -0,0 +1,105 @@
> [...]
> +  // {
> +    inherit supportedTargetFlutterPlatforms;
> +
> +    constants = self.callPackage ./constants.nix { };
> +
> +    depot_tools = fetchgit {
> +      url = "https://chromium.googlesource.com/chromium/tools/depot_tools.git";
> +      rev = "a0e694f18f15b364d2f9c23c4dde396bfc973fd1";

I don't understand what commit id refers to? The rev here refers to the latest commit at that time.
