From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.systemd-manager: 19 -> 20
Date: Sun, 12 Apr 2026 14:43:52 +0000
Message-ID: <509269.rc3069607858@nixpkgs.nixlore.dev>
In-Reply-To: <509269.rc3069564661@nixpkgs.nixlore.dev>
References: <509269@nixpkgs.nixlore.dev> <509269.rc3069564661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509269#discussion_r3069607858
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/systemd-manager/default.nix b/pkgs/desktops/gnome/extensions/systemd-manager/default.nix
> @@ -18,15 +18,15 @@ assert lib.elem allowPolkitPolicy [
> [...]
>  stdenvNoCC.mkDerivation rec {
>    pname = "gnome-shell-extension-systemd-manager";
> -  version = "19";
> +  version = "20";
>  
>    # Upstream doesn't post new versions in extensions.gnome.org anymore, see also:
> -  # https://github.com/hardpixel/systemd-manager/issues/19
> +  # https://github.com/hardpixel/systemd-manager/issues/20

> Suggested change
> ```diff
> -  # https://github.com/hardpixel/systemd-manager/issues/20
> +  # https://github.com/hardpixel/systemd-manager/issues/19
> ```

LOL :). Should be reported to `nixpkgs-update`, but it is so rare that I wouldn't bother..
