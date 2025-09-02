From: "MortenSlingsby" <MortenSlingsby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.arro3: Init at 0.5.1
Date: Tue, 02 Sep 2025 08:13:26 +0000
Message-ID: <433369.rc2315283462@nixpkgs.nixlore.dev>
In-Reply-To: <433369.rc2311114238@nixpkgs.nixlore.dev>
References: <433369@nixpkgs.nixlore.dev> <433369.rc2311114238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433369#discussion_r2315283462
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

Tthanks for the explaination, appreciated :)  

Will leave as is for now then
