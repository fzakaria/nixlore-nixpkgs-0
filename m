From: "LordMZTE" <LordMZTE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] magnetic-catppuccin-gtk: bring back package at 1.0.1
Date: Sat, 01 Aug 2026 19:46:05 +0000
Message-ID: <547916.rc3696480915@nixpkgs.nixlore.dev>
In-Reply-To: <547916.patch.f443c19ffe48@nixpkgs.nixlore.dev>
References: <547916@nixpkgs.nixlore.dev> <547916.patch.f443c19ffe48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547916#discussion_r3696480915
X-GitHub-Login: LordMZTE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magnetic-catppuccin-gtk/package.nix b/pkgs/by-name/ma/magnetic-catppuccin-gtk/package.nix
> @@ -0,0 +1,127 @@
> [...]
> +    "light"
> +    "dark"
> +  ];
> +  validSizes = [
> +    "standard"
> +    "compact"
> +  ];
> +  validTweaks = [

This doesn't match upstream anymore.  For example, try to set `tweaks =  [ "outline" ]`:
```
--tweaks                Specify versions for GTK application tweaks:
                         1. [frappe|macchiato] Colour scheme versions
                         2. black         Pure black background version
                         3. border        Windows with 2px border style
                         4. macos         macOS-style window buttons
                         5. radius        Set custom border radius (0 to 32)
```
