From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add packages for Nunito and Nunito Sans fonts
Date: Sat, 07 Feb 2026 17:35:56 +0000
Message-ID: <488020.rc2777832139@nixpkgs.nixlore.dev>
In-Reply-To: <488020.r3767470407@nixpkgs.nixlore.dev>
References: <488020@nixpkgs.nixlore.dev> <488020.r3767470407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488020#discussion_r2777832139
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9487,6 +9487,10 @@ with pkgs;
>      stdenv = gccStdenv;
>    };
>  
> +  nunito = callPackage ../data/fonts/nunito { };
> +
> +  nunito-sans = callPackage ../data/fonts/nunito-sans { };

Nowadays we put all new packages in `pkgs/by-name/`.
