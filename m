From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.zbar: fix and rename from python3Packages.python-zbar
Date: Sat, 08 Aug 2026 18:04:50 +0000
Message-ID: <550350.rc3741268463@nixpkgs.nixlore.dev>
In-Reply-To: <550350.patch.0c2518e5116b@nixpkgs.nixlore.dev>
References: <550350@nixpkgs.nixlore.dev> <550350.patch.0c2518e5116b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550350#discussion_r3741268463
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -17261,7 +17251,9 @@ self: super: with self; {
>  
>    pyzabbix = callPackage ../development/python-modules/pyzabbix { };
>  
> -  pyzbar = callPackage ../development/python-modules/pyzbar { };
> +  pyzbar = callPackage ../development/python-modules/pyzbar {
> +    libzbar = pkgs.zbar;

edit this inline of the package
