From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.kdenlive: add missing qtimageformats dependency
Date: Mon, 01 Jun 2026 14:21:55 +0000
Message-ID: <526323.rc3334842967@nixpkgs.nixlore.dev>
In-Reply-To: <526323.patch.f63ca3efd9fa@nixpkgs.nixlore.dev>
References: <526323@nixpkgs.nixlore.dev> <526323.patch.f63ca3efd9fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526323#discussion_r3334842967
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/gear/kdenlive/default.nix b/pkgs/kde/gear/kdenlive/default.nix
> @@ -40,10 +42,11 @@ mkKdeDerivation {
> [...]
>      qtmultimedia
>      qtnetworkauth
> +    qtimageformats # webp
>  
>      kddockwidgets
> -    qqc2-desktop-style
>      kio-extras
> +    qqc2-desktop-style

This change doesn't seem necessary?
