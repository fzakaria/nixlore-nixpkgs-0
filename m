From: "sigmonsays" <sigmonsays@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sncli: init at 0.4.4
Date: Tue, 22 Jul 2025 13:06:52 +0000
Message-ID: <427228.rc2222475599@nixpkgs.nixlore.dev>
In-Reply-To: <427228.rc2222444581@nixpkgs.nixlore.dev>
References: <427228@nixpkgs.nixlore.dev> <427228.rc2222444581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427228#discussion_r2222475599
X-GitHub-Login: sigmonsays
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -16646,6 +16646,8 @@ self: super: with self; {
>  
>    snaptime = callPackage ../development/python-modules/snaptime { };
>  
> +  sncli = callPackage ../by-name/sn/sncli/package.nix { };

thanks, done
