From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaziFlavors.gruvbox-dark: init
Date: Tue, 23 Dec 2025 10:12:37 +0000
Message-ID: <473362.rc2642675410@nixpkgs.nixlore.dev>
In-Reply-To: <473362.patch.a0877fad588b@nixpkgs.nixlore.dev>
References: <473362@nixpkgs.nixlore.dev> <473362.patch.a0877fad588b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473362#discussion_r2642675410
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14131,6 +14131,8 @@ with pkgs;
>  
>    yaziPlugins = recurseIntoAttrs (callPackage ../by-name/ya/yazi/plugins { });
>  
> +  yaziFlavors = recurseIntoAttrs (callPackage ../by-name/ya/yazi/flavors { });

How is it different from yazi plugins? Must be imported differently?
