From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] various: gnome-circle 2026-08-29 updates
Date: Sun, 30 Aug 2026 12:16:38 +0000
Message-ID: <557740.rc3889337540@nixpkgs.nixlore.dev>
In-Reply-To: <557740.rc3887822995@nixpkgs.nixlore.dev>
References: <557740@nixpkgs.nixlore.dev> <557740.rc3887822995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557740#discussion_r3889337540
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/curtail/package.nix b/pkgs/by-name/cu/curtail/package.nix
> @@ -79,11 +79,10 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
>      )
>    '';
>  
> -  passthru = {
> -    updateScript = nix-update-script { };
> -  };
> +  passthru.updateScript = nix-update-script { };

> I don't think there is going to be anything added to `passthru` any time soon so I just reduced a bit of vertical space.

Still this is too cosmetic, and since you are not a maintainer of this package, it is not out of place IMO.
