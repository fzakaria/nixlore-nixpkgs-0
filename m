From: "mBornand" <mBornand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf-unwrapped: 159.0-1 -> 159.0.1-1
Date: Wed, 04 Nov 2026 21:17:27 +0000
Message-ID: <583244.rc4473446530@nixpkgs.nixlore.dev>
In-Reply-To: <583244.rc4471441179@nixpkgs.nixlore.dev>
References: <583244@nixpkgs.nixlore.dev> <583244.rc4471441179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583244#discussion_r4473446530
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librewolf-unwrapped/librewolf.nix b/pkgs/by-name/li/librewolf-unwrapped/librewolf.nix
> @@ -58,6 +58,11 @@ rec {
>      cp ${source}/patches/pref-pane/librewolf.inc.xhtml browser/components/preferences
>      cp ${source}/patches/pref-pane/librewolf.js browser/components/preferences
>  
> +    cp ${source}/settings/librewolf.cfg lw/
> +    cp ${source}/settings/distribution/policies.json lw/
> +    cp ${source}/settings/defaults/pref/local-settings.js lw/

applied
