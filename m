From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hypr{launcher,pwcenter,toolkit,wire}: init at 0.1.0
Date: Wed, 22 Oct 2025 11:36:48 +0000
Message-ID: <453264.rc2451791561@nixpkgs.nixlore.dev>
In-Reply-To: <453264@nixpkgs.nixlore.dev>
References: <453264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453264#discussion_r2451791561
X-GitHub-Login: wolfgangwalther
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

Please have a look at https://github.com/NixOS/nixpkgs/pull/453948/commits/1aafd741004439f420409157e7f2f41182668bc0 and don't introduce this pattern anymore - we are going to assert against it very soon in https://github.com/NixOS/nixpkgs/pull/454525.
