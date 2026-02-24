From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {nixos/,}light: drop
Date: Tue, 24 Feb 2026 21:00:30 +0000
Message-ID: <493773.rc2849518913@nixpkgs.nixlore.dev>
In-Reply-To: <493773.patch.aa9bc0cb9dbd@nixpkgs.nixlore.dev>
References: <493773@nixpkgs.nixlore.dev> <493773.patch.aa9bc0cb9dbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493773#discussion_r2849518913
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1106,6 +1106,7 @@ mapAliases {
>    libXxf86dga = libxxf86dga; # Added 2026-02-06
>    libXxf86misc = libxxf86misc; # Added 2026-02-06
>    libXxf86vm = libxxf86vm; # Added 2026-02-06
> +  light = throw "'light' has been removed because it was unmaintained. brightnessctl and acpilight provide similar functionality."; # added 2026-02-24

```suggestion
  light = throw "'light' has been removed because it was unmaintained. brightnessctl and acpilight provide similar functionality."; # Added 2026-02-24
```
Also fails treefmt check
