From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cygwin: add as a cross-compilation target, and get hello to build
Date: Thu, 25 Sep 2025 11:26:41 +0000
Message-ID: <444470.rc2378769049@nixpkgs.nixlore.dev>
In-Reply-To: <444470.patch.a91a232d1077@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev> <444470.patch.a91a232d1077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470#discussion_r2378769049
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cocom-tool-set/package.nix b/pkgs/by-name/co/cocom-tool-set/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    bison
> +  ];
> +
> +  hardeningDisable = [ "format" ];
> +
> +  meta = {
> +    description = "Tool set oriented towards the creation of compilers";
> +    homepage = "https://cocom.sourceforge.net/";

When I open this I get "The development of COCOM and the programming language DINO has been moved to https://github.com/dino-lang/dino.".  The last commit in the new repo was six years ago.  This makes me a bit concerned about its future.  Is using something else on the horizon?
