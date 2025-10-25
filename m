From: "Zerodya" <Zerodya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprfreeze: init at 1.2.0
Date: Sat, 25 Oct 2025 09:52:29 +0000
Message-ID: <454367.rc2462697046@nixpkgs.nixlore.dev>
In-Reply-To: <454367.rc2462353263@nixpkgs.nixlore.dev>
References: <454367@nixpkgs.nixlore.dev> <454367.rc2462353263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454367#discussion_r2462697046
X-GitHub-Login: Zerodya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2052,6 +2052,10 @@ with pkgs;
>      stdenv = gcc15Stdenv;
>    };
>  
> +  hyprfreeze = callPackage ../by-name/hy/hyprfreeze/package.nix {
> +    stdenv = gcc15Stdenv;
> +  };
> +

How come there is no need to add it to `all-packages.nix`? I was under the impression that it was required when adding a new package? I am new to NixOS and to contributing to nixpkgs so I would love to know more.
