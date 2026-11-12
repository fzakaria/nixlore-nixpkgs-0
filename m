From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] xtb/Grimme updates
Date: Thu, 12 Nov 2026 14:34:52 +0000
Message-ID: <585531.rc4551818924@nixpkgs.nixlore.dev>
In-Reply-To: <585531.patch.730b038edb75@nixpkgs.nixlore.dev>
References: <585531@nixpkgs.nixlore.dev> <585531.patch.730b038edb75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585531#discussion_r4551818924
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9505,7 +9505,7 @@ with pkgs;
>  
>    ### SCIENCE/CHEMISTY
>  
> -  libxc_7 = pkgs.libxc.override { version = "7.0.0"; };
> +  libxc_7 = pkgs.libxc.override { version = "7.1.2"; };

this override could be moved to pkgs/by-name/
