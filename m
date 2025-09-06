From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pycayennelpp: init at 2.4.0
Date: Sat, 06 Sep 2025 18:39:25 +0000
Message-ID: <432342.rc2328181578@nixpkgs.nixlore.dev>
In-Reply-To: <432342.rc2296288582@nixpkgs.nixlore.dev>
References: <432342@nixpkgs.nixlore.dev> <432342.rc2296288582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432342#discussion_r2328181578
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycayennelpp/default.nix b/pkgs/development/python-modules/pycayennelpp/default.nix
> @@ -0,0 +1,35 @@
> +{
> +  lib,
> +  python3Packages,

Not exactly sure anymore. I was working on that branch to catch asserts and throws on the outpaths step.. but not sure how I would have hit that error, because I certainly had aliases *disabled* as well. Probably while debugging in a `nix repl` with aliases enabled I somehow hit this...
