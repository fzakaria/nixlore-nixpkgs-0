From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pandas-ta: remove
Date: Wed, 15 Jul 2026 13:47:14 +0000
Message-ID: <542195.rc3587787469@nixpkgs.nixlore.dev>
In-Reply-To: <542195.patch.8dc9585a1845@nixpkgs.nixlore.dev>
References: <542195@nixpkgs.nixlore.dev> <542195.patch.8dc9585a1845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542195#discussion_r3587787469
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -12747,7 +12747,7 @@ self: super: with self; {
>  
>    pandas-stubs = callPackage ../development/python-modules/pandas-stubs { };
>  
> -  pandas-ta = callPackage ../development/python-modules/pandas-ta { };
> +  pandas-ta = throw "pandas-ta has been removed: abandoned upstream"; # added 2026-07-15

```suggestion
```
