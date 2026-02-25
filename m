From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {nixos/,}light: drop
Date: Wed, 25 Feb 2026 06:11:37 +0000
Message-ID: <493773.rc2851060152@nixpkgs.nixlore.dev>
In-Reply-To: <493773.rc2849518913@nixpkgs.nixlore.dev>
References: <493773@nixpkgs.nixlore.dev> <493773.rc2849518913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493773#discussion_r2851060152
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1106,6 +1106,7 @@ mapAliases {
>    libXxf86dga = libxxf86dga; # Added 2026-02-06
>    libXxf86misc = libxxf86misc; # Added 2026-02-06
>    libXxf86vm = libxxf86vm; # Added 2026-02-06
> +  light = throw "'light' has been removed because it was unmaintained. brightnessctl and acpilight provide similar functionality."; # added 2026-02-24

Fixed this, but I don't think this really matters? There are lowercase `added`s all over. (Looks like there's less now, probably because the aliases get removed over time.)
