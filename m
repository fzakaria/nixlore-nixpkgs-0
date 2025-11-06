From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.bloodyad: 2.1.21 -> 2.5.0 (includes fixes to dependencies)
Date: Thu, 06 Nov 2025 20:33:02 +0000
Message-ID: <457902.rc2500754894@nixpkgs.nixlore.dev>
In-Reply-To: <457902.patch.a090aa84b715@nixpkgs.nixlore.dev>
References: <457902@nixpkgs.nixlore.dev> <457902.patch.a090aa84b715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457902#discussion_r2500754894
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7870,6 +7870,8 @@ self: super: with self; {
>  
>    keras = callPackage ../development/python-modules/keras { };
>  
> +  kerbad = callPackage ../development/python-modules/kerbad { };

You need to add an alias in `python-aliases.nix`
