From: "drawbu" <drawbu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.tess: fix build failure; adopt
Date: Fri, 20 Mar 2026 16:33:37 +0000
Message-ID: <501491.rc2966768444@nixpkgs.nixlore.dev>
In-Reply-To: <501491.rc2964879005@nixpkgs.nixlore.dev>
References: <501491@nixpkgs.nixlore.dev> <501491.rc2964879005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501491#discussion_r2966768444
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tess/default.nix b/pkgs/development/python-modules/tess/default.nix
> @@ -30,6 +30,8 @@ buildPythonPackage rec {
>      scipy
>    ];
>  
> +  patches = [ ./scipy_sph_harm.patch ];

sure! I just added it
