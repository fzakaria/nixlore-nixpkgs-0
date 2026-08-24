From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scanservjs: 3.1.0 -> 3.3.0
Date: Mon, 24 Aug 2026 05:49:23 +0000
Message-ID: <555912.rc3840974299@nixpkgs.nixlore.dev>
In-Reply-To: <555912.patch.d31e13c3ffa0@nixpkgs.nixlore.dev>
References: <555912@nixpkgs.nixlore.dev> <555912.patch.d31e13c3ffa0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555912#discussion_r3840974299
X-GitHub-Login: bjornfor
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

Isn't this logically more "preConfigure" than "postPatch"? (Since it runs config hooks.)
