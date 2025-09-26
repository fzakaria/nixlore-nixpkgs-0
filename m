From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add Ringboard pkg and service module
Date: Fri, 26 Sep 2025 11:33:54 +0000
Message-ID: <445583.rc2382101086@nixpkgs.nixlore.dev>
In-Reply-To: <445583.rc2380927930@nixpkgs.nixlore.dev>
References: <445583@nixpkgs.nixlore.dev> <445583.rc2380927930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445583#discussion_r2382101086
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12742,6 +12740,8 @@ with pkgs;
>  
>    rgp = libsForQt5.callPackage ../development/tools/rgp { };
>  
> +  ringboard-wayland = callPackage ../by-name/ri/ringboard.nix { backend = "wayland"; };

Good catch!
