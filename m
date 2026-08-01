From: "Username404-59" <Username404-59@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] magnetic-catppuccin-gtk: bring back package at 1.0.1
Date: Sat, 01 Aug 2026 22:43:13 +0000
Message-ID: <547916.rc3696830802@nixpkgs.nixlore.dev>
In-Reply-To: <547916.rc3696492986@nixpkgs.nixlore.dev>
References: <547916@nixpkgs.nixlore.dev> <547916.rc3696492986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547916#discussion_r3696830802
X-GitHub-Login: Username404-59
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magnetic-catppuccin-gtk/package.nix b/pkgs/by-name/ma/magnetic-catppuccin-gtk/package.nix
> @@ -0,0 +1,127 @@
> [...]
> +  jdupes,
> +  nix-update-script,
> +  sassc,
> +  accent ? [ "default" ],
> +  shade ? "dark",
> +  size ? "standard",
> +  tweaks ? [ ],
> +}:

oh yep I didn't bother to test all of them as it somehow installed fine. will fix
