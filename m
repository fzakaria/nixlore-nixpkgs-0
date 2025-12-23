From: "valyntyler" <valyntyler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaziFlavors.gruvbox-dark: init
Date: Tue, 23 Dec 2025 14:56:56 +0000
Message-ID: <473362.rc2643473318@nixpkgs.nixlore.dev>
In-Reply-To: <473362.rc2642675410@nixpkgs.nixlore.dev>
References: <473362@nixpkgs.nixlore.dev> <473362.rc2642675410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473362#discussion_r2643473318
X-GitHub-Login: valyntyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14131,6 +14131,8 @@ with pkgs;
>  
>    yaziPlugins = recurseIntoAttrs (callPackage ../by-name/ya/yazi/plugins { });
>  
> +  yaziFlavors = recurseIntoAttrs (callPackage ../by-name/ya/yazi/flavors { });

> How is it different from yazi plugins? Must be imported differently?

Yazi uses the metaphor of _flavors_. They're like plugins that only apply theming. I think nixpkgs should respect that metaphor.
https://yazi-rs.github.io/docs/flavors/overview/
