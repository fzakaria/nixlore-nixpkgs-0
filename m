From: "lunagl" <lunagl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stalwart: 0.15.5 -> 0.16.10
Date: Fri, 19 Jun 2026 07:25:25 +0000
Message-ID: <531887.rc3440928413@nixpkgs.nixlore.dev>
In-Reply-To: <531887.patch.e84561a8ea9c@nixpkgs.nixlore.dev>
References: <531887@nixpkgs.nixlore.dev> <531887.patch.e84561a8ea9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531887#discussion_r3440928413
X-GitHub-Login: lunagl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7727,10 +7916,10 @@ with pkgs;
> [...]
>  
> -  stalwart-webadmin = stalwart.webadmin;
> -  stalwart-spam-filter = stalwart.spam-filter;
> +  stalwart-webadmin = stalwart_0_15.webadmin;
> +  stalwart-spam-filter = stalwart_0_15.spam-filter;
>  
> -  stalwart-enterprise = stalwart.override {
> +  stalwart-enterprise = stalwart_0_15.override {

If we're deprecating the unversioned `stalwart` package then these should also be warnings.
