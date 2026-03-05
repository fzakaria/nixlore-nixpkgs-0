From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.typedmonarchmoney: 0.4.4 -> 0.5.0
Date: Thu, 05 Mar 2026 21:26:39 +0000
Message-ID: <496789.rc2892415046@nixpkgs.nixlore.dev>
In-Reply-To: <496789.patch.f93d1c636f8e@nixpkgs.nixlore.dev>
References: <496789@nixpkgs.nixlore.dev> <496789.patch.f93d1c636f8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496789#discussion_r2892415046
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -10090,7 +10090,7 @@ self: super: with self; {
>  
>    monai-deploy = callPackage ../development/python-modules/monai-deploy { };
>  
> -  monarchmoney = callPackage ../development/python-modules/monarchmoney { };

We should add an alias to `python-aliases.nix`.
