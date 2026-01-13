From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrapGAppsNoGuiHook: fix cross usage for networkd-dispatcher
Date: Tue, 13 Jan 2026 14:36:49 +0000
Message-ID: <472023.rc2686707823@nixpkgs.nixlore.dev>
In-Reply-To: <472023.rc2636879221@nixpkgs.nixlore.dev>
References: <472023@nixpkgs.nixlore.dev> <472023.rc2636879221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472023#discussion_r2686707823
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -918,7 +918,7 @@ with pkgs;
>    };
>  
>    wrapGAppsNoGuiHook = callPackage ../build-support/setup-hooks/wrap-gapps-hook {
> -    makeWrapper = makeBinaryWrapper;
> +    makeWrapper = buildPackages.makeBinaryWrapper;

Maybe I mixed some things up while testing this. I don't know anymore. The change got already reverted and I leave it at that for now.
