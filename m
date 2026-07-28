From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aodhclient: 3.10.1 -> 3.11.0, rename from python3Packages.python-aodhclient to match python metadata
Date: Tue, 28 Jul 2026 21:45:57 +0000
Message-ID: <546717.rc3669405612@nixpkgs.nixlore.dev>
In-Reply-To: <546717.patch.67f977d6c079@nixpkgs.nixlore.dev>
References: <546717@nixpkgs.nixlore.dev> <546717.patch.67f977d6c079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546717#discussion_r3669405612
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -16348,7 +16350,7 @@ self: super: with self; {
>  
>    python-aidot = callPackage ../development/python-modules/python-aidot { };
>  
> -  python-aodhclient = callPackage ../development/python-modules/python-aodhclient { };
> +  python-aodhclient = throw "'python-aodhclient' has been renamed to/replaced by 'aodhclient'"; # added 2026-07-28

This must go into python-aliases.nix
