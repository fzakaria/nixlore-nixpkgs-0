From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] various: gnome-circle 2026-08-29 updates
Date: Sat, 29 Aug 2026 22:17:10 +0000
Message-ID: <557740.rc3887822995@nixpkgs.nixlore.dev>
In-Reply-To: <557740.patch.101c6eb5a6d4@nixpkgs.nixlore.dev>
References: <557740@nixpkgs.nixlore.dev> <557740.patch.101c6eb5a6d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557740#discussion_r3887822995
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

This kind of diffs are just noise IMO, and I'd actually argue that the former form is better.
