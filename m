From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pantheon.xdg-desktop-portal-pantheon: 8.2.0 -> 8.2.0-unstable-2026-06-04
Date: Thu, 04 Jun 2026 15:45:34 +0000
Message-ID: <527865.rc3357223977@nixpkgs.nixlore.dev>
In-Reply-To: <527865.patch.3975cf427020@nixpkgs.nixlore.dev>
References: <527865@nixpkgs.nixlore.dev> <527865.patch.3975cf427020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527865#discussion_r3357223977
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/pantheon/services/xdg-desktop-portal-pantheon/default.nix b/pkgs/desktops/pantheon/services/xdg-desktop-portal-pantheon/default.nix
> @@ -19,15 +19,15 @@
> [...]
>    pname = "xdg-desktop-portal-pantheon";
> -  version = "8.2.0";
> +  version = "8.2.0-unstable-2026-06-04";
>  
>    src = fetchFromGitHub {
>      owner = "elementary";
>      repo = "portals";
> -    tag = version;

we could comment out this line to easily revert back at the next release. i'm not sure if that is commonly done in nixpkgs
