From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tutanota-desktop: 299.250725.1 -> 301.250806.1
Date: Sun, 10 Aug 2025 16:07:11 +0000
Message-ID: <432506.rc2265345108@nixpkgs.nixlore.dev>
In-Reply-To: <432506.patch.df955a9eeffa@nixpkgs.nixlore.dev>
References: <432506@nixpkgs.nixlore.dev> <432506.patch.df955a9eeffa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432506#discussion_r2265345108
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tutanota-desktop/package.nix b/pkgs/by-name/tu/tutanota-desktop/package.nix
> @@ -7,11 +7,11 @@
> [...]
>    pname = "tutanota-desktop";
> -  version = "299.250725.1";
> +  version = "301.250806.1";
>  
>    src = fetchurl {
>      url = "https://github.com/tutao/tutanota/releases/download/tutanota-desktop-release-${version}/tutanota-desktop-linux.AppImage";
> -    hash = "sha256-nZ9LdXqGAEeCM/1tzfz0jnq6AyamobmP/vNgJoHjfhs=";
> +    sha256 = "1ab8rnv83vpjvj9a12a3m435f7mjgahmbb0qcdcy4bmgqgaz0wdy";

and `hash` is now preferred over hash-specific fields
```suggestion
    hash = "1ab8rnv83vpjvj9a12a3m435f7mjgahmbb0qcdcy4bmgqgaz0wdy";
```
have you read some outdated docs?
