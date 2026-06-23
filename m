From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.afdko: 4.0.2 -> 5.0.1
Date: Tue, 23 Jun 2026 09:17:14 +0000
Message-ID: <510112.rc3458488446@nixpkgs.nixlore.dev>
In-Reply-To: <510112.rc3458455155@nixpkgs.nixlore.dev>
References: <510112@nixpkgs.nixlore.dev> <510112.rc3458455155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510112#discussion_r3458488446
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/afdko/default.nix b/pkgs/development/python-modules/afdko/default.nix
> @@ -51,37 +65,19 @@ buildPythonPackage (finalAttrs: {
> [...]
> -      ];
> -      hash = "sha256-Ao5AUVm1h4a3qidqlBFWdC7jiXyBfXQEnsT7XsXXXRU=";
> -    })
>    ];
>  
>    env = {
> +    FORCE_SYSTEM_ANTLR4 = true;
>      # Use system libxml2

I agree but I didn't wanna change existing stuff
