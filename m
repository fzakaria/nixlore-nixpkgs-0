From: "eliasnaur" <eliasnaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] go_1_27: 1.27rc3 -> 1.27.0
Date: Tue, 25 Aug 2026 12:50:05 +0000
Message-ID: <556082.rc3853108947@nixpkgs.nixlore.dev>
In-Reply-To: <556082.patch.e10ea552ae4e@nixpkgs.nixlore.dev>
References: <556082@nixpkgs.nixlore.dev> <556082.patch.e10ea552ae4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556082#discussion_r3853108947
X-GitHub-Login: eliasnaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7311,8 +7311,8 @@ with pkgs;
>    go = go_1_26;
>    buildGoModule = buildGo126Module;
>  
> -  go_latest = go_1_26;
> -  buildGoLatestModule = buildGo126Module;
> +  go_latest = go_1_27;
> +  buildGoLatestModule = buildGo127Module;

Is this change appropriate for backporting?
