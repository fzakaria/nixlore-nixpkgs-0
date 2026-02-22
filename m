From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Remove xfitter
Date: Sun, 22 Feb 2026 10:48:47 +0000
Message-ID: <473642.rc2837583619@nixpkgs.nixlore.dev>
In-Reply-To: <473642.patch.27db79603897@nixpkgs.nixlore.dev>
References: <473642@nixpkgs.nixlore.dev> <473642.patch.27db79603897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473642#discussion_r2837583619
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1916,6 +1919,7 @@ mapAliases {
>    xf86videovmware = xf86-video-vmware; # Added 2026-01-19
>    xf86videovoodoo = xf86-video-voodoo; # Added 2026-01-19
>    xf86videowsfb = throw "The Xorg BSD wsdisplay framebuffer video driver is broken and hasn't had a release since 2012"; # added 2025-12-13
> +  xfitter = throw "'xfitter' has been removed"; # Added 2025-12-23

Please add a short reasoning for removal to the message
