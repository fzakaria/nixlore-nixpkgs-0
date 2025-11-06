From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.bloodyad: 2.1.21 -> 2.5.0 (includes fixes to dependencies)
Date: Thu, 06 Nov 2025 21:30:10 +0000
Message-ID: <457902.rc2500932410@nixpkgs.nixlore.dev>
In-Reply-To: <457902.rc2500792296@nixpkgs.nixlore.dev>
References: <457902@nixpkgs.nixlore.dev> <457902.rc2500792296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457902#discussion_r2500932410
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1694,6 +1694,8 @@ self: super: with self; {
>  
>    badauth = callPackage ../development/python-modules/badauth { };
>  
> +  badldap = callPackage ../development/python-modules/badldap { };
> +

done
