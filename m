From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hypr{launcher,pwcenter,toolkit,wire}: init at 0.1.0
Date: Wed, 22 Oct 2025 15:36:34 +0000
Message-ID: <453264.rc2452522316@nixpkgs.nixlore.dev>
In-Reply-To: <453264.rc2451791561@nixpkgs.nixlore.dev>
References: <453264@nixpkgs.nixlore.dev> <453264.rc2451791561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453264#discussion_r2452522316
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2080,6 +2083,10 @@ with pkgs;
>      stdenv = gcc15Stdenv;
>    };
>  
> +  hyprlauncher = callPackage ../by-name/hy/hyprlauncher/package.nix {
> +    stdenv = gcc15Stdenv;
> +  };

I'll change it back then.
It got recommended to me before.
