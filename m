From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] accuweather: migrate accuweather to by name
Date: Tue, 02 Dec 2025 15:47:39 +0000
Message-ID: <467146.rc2581774602@nixpkgs.nixlore.dev>
In-Reply-To: <467146.patch.1281ad3b3631@nixpkgs.nixlore.dev>
References: <467146@nixpkgs.nixlore.dev> <467146.patch.1281ad3b3631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467146#discussion_r2581774602
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -47,7 +47,7 @@ self: super: with self; {
>  
>    accupy = callPackage ../development/python-modules/accupy { };
>  
> -  accuweather = callPackage ../development/python-modules/accuweather { };
> +  accuweather = callPackage ../by-name/ac/accuweather/package.nix { };

Why are you migrating a python module?
