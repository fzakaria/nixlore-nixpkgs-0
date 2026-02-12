From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthingtray: migrate to by-name
Date: Thu, 12 Feb 2026 03:08:10 +0000
Message-ID: <435073.rc2796556771@nixpkgs.nixlore.dev>
In-Reply-To: <435073.patch.bebfb35f6776@nixpkgs.nixlore.dev>
References: <435073@nixpkgs.nixlore.dev> <435073.patch.bebfb35f6776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435073#discussion_r2796556771
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9491,7 +9491,11 @@ with pkgs;
> 
>    tex-gyre = recurseIntoAttrs (callPackages ../data/fonts/tex-gyre { });
> 
> +<<<<<<< HEAD

theese too
