From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.albumentationsx: disable telemetry by default
Date: Sat, 08 Aug 2026 11:21:08 +0000
Message-ID: <546159.rc3740571006@nixpkgs.nixlore.dev>
In-Reply-To: <546159.rc3689884939@nixpkgs.nixlore.dev>
References: <546159@nixpkgs.nixlore.dev> <546159.rc3689884939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546159#discussion_r3740571006
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/albumentationsx/default.nix b/pkgs/development/python-modules/albumentationsx/default.nix
> @@ -48,6 +48,12 @@ buildPythonPackage (finalAttrs: {
>      hash = "sha256-exCQwduQM29K5Omb48KYIqm2D4yfOKFFEr37zhIvACY=";
>    };
>  
> +  patches = [ ./disable-telemetry-by-default.patch ];

Done.
