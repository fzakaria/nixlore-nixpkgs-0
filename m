From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mango: 0.16.0 -> 0.16.1, swayfx-unwrapped: 0.5.3 -> 0.6, merge scenefx
Date: Thu, 13 Aug 2026 12:18:36 +0000
Message-ID: <552219.rc3775242944@nixpkgs.nixlore.dev>
In-Reply-To: <552219.rc3774316521@nixpkgs.nixlore.dev>
References: <552219@nixpkgs.nixlore.dev> <552219.rc3774316521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552219#discussion_r3775242944
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8798,12 +8798,6 @@ with pkgs;
>      wlroots_0_20
>      ;
>  
> -  inherit (callPackages ../development/libraries/scenefx { })
> -    scenefx_0_4
> -    scenefx_0_5

thats not how nixpkgs works tho
