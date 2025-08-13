From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] go,buildGoModule: 1.24 -> 1.25; go_1_23,buildGo123Module: remove
Date: Wed, 13 Aug 2025 11:17:15 +0000
Message-ID: <433348.rc2273038240@nixpkgs.nixlore.dev>
In-Reply-To: <433348.patch.44fe12cb37f7@nixpkgs.nixlore.dev>
References: <433348@nixpkgs.nixlore.dev> <433348.patch.44fe12cb37f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433348#discussion_r2273038240
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/local-ai/package.nix b/pkgs/by-name/lo/local-ai/package.nix
> @@ -15,7 +15,7 @@
>    ffmpeg,
>    cmake,
>    pkg-config,
> -  buildGo123Module,
> +  buildGoModule, # unpinned on removal of buildGo123Module

I would prefer if we had one comment at meta.broken will all information and not split. If the package gets update and meta.broken removed, then I fear that this line will stay.
