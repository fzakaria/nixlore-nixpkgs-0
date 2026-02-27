From: "Coca162" <Coca162@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scdl: 2.12.4 -> 3.0.4
Date: Fri, 27 Feb 2026 00:56:32 +0000
Message-ID: <476720.rc2861999835@nixpkgs.nixlore.dev>
In-Reply-To: <476720.rc2861980428@nixpkgs.nixlore.dev>
References: <476720@nixpkgs.nixlore.dev> <476720.rc2861980428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476720#discussion_r2861999835
X-GitHub-Login: Coca162
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scdl/package.nix b/pkgs/by-name/sc/scdl/package.nix
> @@ -7,25 +7,21 @@
> [...]
> -    hash = "sha256-5+3ok7UcJEdUW45bdPGkkvk+k/NYIpEi0URNuQ6e0vk=";
> +    hash = "sha256-r7cvsoKTWE0W/pbjmbaGqra9+qb1MDxf2B5C/rdrCdU=";
>    };
>  
>    build-system = [ python3Packages.setuptools ];
>  
>    dependencies = with python3Packages; [
>      docopt-ng

Worked without this but will follow upstream
