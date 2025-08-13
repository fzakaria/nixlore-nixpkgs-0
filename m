From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] go,buildGoModule: 1.24 -> 1.25; go_1_23,buildGo123Module: remove
Date: Wed, 13 Aug 2025 11:28:35 +0000
Message-ID: <433348.rc2273073544@nixpkgs.nixlore.dev>
In-Reply-To: <433348.rc2273056786@nixpkgs.nixlore.dev>
References: <433348@nixpkgs.nixlore.dev> <433348.rc2273056786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433348#discussion_r2273073544
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9644,8 +9644,8 @@ with pkgs;
> [...]
>    # the unversioned attributes should always point to the same go version
> -  go = go_1_24;
> -  buildGoModule = buildGo124Module;
> +  go = go_1_25;
> +  buildGoModule = buildGo125Module;
>  
>    go_latest = go_1_24;
>    buildGoLatestModule = buildGo124Module;

That already happened on master via https://github.com/NixOS/nixpkgs/pull/433239.

I've cherry-picked https://github.com/NixOS/nixpkgs/pull/433348/commits/6c1f32536a3f1a99d4ca773db7a3b4a1b33abffb so this PR makes sense on staging.
