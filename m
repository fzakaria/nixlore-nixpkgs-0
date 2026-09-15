From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blender-oneapi: init
Date: Tue, 15 Sep 2026 15:09:45 +0000
Message-ID: <541907.rc4017146392@nixpkgs.nixlore.dev>
In-Reply-To: <541907@nixpkgs.nixlore.dev>
References: <541907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541907#discussion_r4017146392
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1323,6 +1323,8 @@ with pkgs;
>      bitwarden-directory-connector
>      ;
>  
> +  blender-oneapi = callPackage ../by-name/bl/blender/package.nix { oneapiSupport = true; };
> +

Just to let you know, package variants no longer are added in all-packages but in their own by-name override
