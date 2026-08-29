From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scanservjs: 3.1.0 -> 3.3.0
Date: Sat, 29 Aug 2026 17:11:39 +0000
Message-ID: <555912.rc3887173677@nixpkgs.nixlore.dev>
In-Reply-To: <555912.rc3840974299@nixpkgs.nixlore.dev>
References: <555912@nixpkgs.nixlore.dev> <555912.rc3840974299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555912#discussion_r3887173677
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scanservjs/package.nix b/pkgs/by-name/sc/scanservjs/package.nix
> @@ -1,31 +1,51 @@
> [...]
> +
> +  npmDepsHash = "sha256-BNYRDVGC7wFdv7VKARZee2ea1QcLSX3iwoCGGcsVtag=";
>  
>    patches = [
>      ./nix-compatibility.patch
>    ];
>  
> +  postPatch = ''

Good point
