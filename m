From: "lunagl" <lunagl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stalwart: 0.15.5 -> 0.16.10
Date: Mon, 15 Jun 2026 10:19:34 +0000
Message-ID: <531887.rc3412702879@nixpkgs.nixlore.dev>
In-Reply-To: <531887.patch.e84561a8ea9c@nixpkgs.nixlore.dev>
References: <531887@nixpkgs.nixlore.dev> <531887.patch.e84561a8ea9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531887#discussion_r3412702879
X-GitHub-Login: lunagl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7900,10 +7916,10 @@ with pkgs;
> [...]
>  
> -  stalwart-webadmin = stalwart.webadmin;
> -  stalwart-spam-filter = stalwart.spam-filter;
> +  stalwart-webadmin = stalwart-015x.webadmin;
> +  stalwart-spam-filter = stalwart-015x.spam-filter;
>  
> -  stalwart-enterprise = stalwart.override {
> +  stalwart-enterprise = stalwart-015x.override {

These should be renamed and unversioned names should refer to the `stalwart` package.

I also wonder if we need the aliases at all, but I suppose discoverability is bad otherwise.
