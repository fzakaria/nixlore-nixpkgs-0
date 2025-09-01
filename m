From: "MortenSlingsby" <MortenSlingsby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.arro3: Init at 0.5.1
Date: Mon, 01 Sep 2025 08:09:56 +0000
Message-ID: <433369.rc2313210425@nixpkgs.nixlore.dev>
In-Reply-To: <433369.rc2311114238@nixpkgs.nixlore.dev>
References: <433369@nixpkgs.nixlore.dev> <433369.rc2311114238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433369#discussion_r2313210425
X-GitHub-Login: MortenSlingsby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -905,6 +905,12 @@ self: super: with self; {
> [...]
>    arris-tg2492lg = callPackage ../development/python-modules/arris-tg2492lg { };
>  
> +  arro3-compute = (callPackage ../development/python-modules/arro3 { }).arro3-compute;
> +
> +  arro3-core = (callPackage ../development/python-modules/arro3 { }).arro3-core;
> +
> +  arro3-io = (callPackage ../development/python-modules/arro3 { }).arro3-io;
> +

I'm not aware of callPackages, and see I cannot access it in `python-packages.nix`. I'm not really sure how to correctly import this without the risk of breaking anything, can you help me here?  

In addition we would loose the nice sort by alphabet, as the line starts with inherit. Not sure how much that would matter though.
