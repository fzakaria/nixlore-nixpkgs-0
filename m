From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf-unwrapped: 159.0-1 -> 159.0.1-1
Date: Wed, 04 Nov 2026 22:35:07 +0000
Message-ID: <583244.rc4474198580@nixpkgs.nixlore.dev>
In-Reply-To: <583244.patch.476575cdb430@nixpkgs.nixlore.dev>
References: <583244@nixpkgs.nixlore.dev> <583244.patch.476575cdb430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583244#discussion_r4474198580
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librewolf-unwrapped/librewolf.nix b/pkgs/by-name/li/librewolf-unwrapped/librewolf.nix
> @@ -11,7 +11,7 @@ rec {
>  
>    inherit (src) packageVersion firefox source;
>  
> -  extraPatches = [ "${source}/patches/pref-pane/pref-pane-small.patch" ];
> +  extraPatches = [ ];

We can also get rid of this now since it's unused.
