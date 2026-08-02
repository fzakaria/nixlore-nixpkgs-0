From: "Username404-59" <Username404-59@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] magnetic-catppuccin-gtk: bring back package at 1.0.1
Date: Sun, 02 Aug 2026 00:58:54 +0000
Message-ID: <547916.rc3697121461@nixpkgs.nixlore.dev>
In-Reply-To: <547916.rc3696480915@nixpkgs.nixlore.dev>
References: <547916@nixpkgs.nixlore.dev> <547916.rc3696480915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547916#discussion_r3697121461
X-GitHub-Login: Username404-59
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magnetic-catppuccin-gtk/package.nix b/pkgs/by-name/ma/magnetic-catppuccin-gtk/package.nix
> @@ -0,0 +1,127 @@
> [...]
> +    "light"
> +    "dark"
> +  ];
> +  validSizes = [
> +    "standard"
> +    "compact"
> +  ];
> +  validTweaks = [

fixed the list & took radius out of it since it has a value
