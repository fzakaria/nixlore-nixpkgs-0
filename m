From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayfire: update ecosystem to 0.11.0
Date: Sat, 21 Feb 2026 07:45:57 +0000
Message-ID: <492535.rc2835954011@nixpkgs.nixlore.dev>
In-Reply-To: <492535.rc2835299812@nixpkgs.nixlore.dev>
References: <492535@nixpkgs.nixlore.dev> <492535.rc2835299812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492535#discussion_r2835954011
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/wayfire/plugins.nix b/pkgs/applications/window-managers/wayfire/plugins.nix
> @@ -12,7 +12,8 @@ lib.makeScope pkgs.newScope (
>    {
>      wayfire-plugins-extra = callPackage ./wayfire-plugins-extra.nix { };
>      wcm = callPackage ./wcm.nix { };
> -    wf-shell = callPackage ./wf-shell.nix { };
> +    wf-shell = callPackage ./wf-shell { };
> +    pixdecor = callPackage ./pixdecor.nix { };

I actually haven't noticed pixdecor being there.

As for compatibility, other than wf-config's breaking change I don't think it's going to be a big deal.

I'll withdraw the separate `pixdecor` addition.
