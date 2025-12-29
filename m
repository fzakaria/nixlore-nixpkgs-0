From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rPackages.RBioFormats: fix build and revdeps properly
Date: Mon, 29 Dec 2025 21:47:44 +0000
Message-ID: <472944.rc2651829035@nixpkgs.nixlore.dev>
In-Reply-To: <472944.patch.6772a554bbb9@nixpkgs.nixlore.dev>
References: <472944@nixpkgs.nixlore.dev> <472944.patch.6772a554bbb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472944#discussion_r2651829035
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -1100,6 +1100,7 @@ let
>      blosc = [ pkgs.c-blosc ];
>      EHRmuse = [ pkgs.gsl.dev ];
>      island = [ pkgs.gsl.dev ];
> +    islify = [ pkgs.bftools ];

Why is this necessary when RBioFormats already links to the jar?
