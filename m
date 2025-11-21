From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polari: 46.0 -> 49.0
Date: Fri, 21 Nov 2025 16:54:58 +0000
Message-ID: <463424.rc2550399266@nixpkgs.nixlore.dev>
In-Reply-To: <463424.patch.ac0816b059b7@nixpkgs.nixlore.dev>
References: <463424@nixpkgs.nixlore.dev> <463424.patch.ac0816b059b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463424#discussion_r2550399266
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polari/package.nix b/pkgs/by-name/po/polari/package.nix
> @@ -44,15 +45,32 @@ stdenv.mkDerivation rec {
> [...]
> +    # https://gitlab.gnome.org/GNOME/polari/-/merge_requests/320
> +    ./0001-joinDialog-Fix-detecting-pointer-devices.patch
> +
> +    # https://gitlab.gnome.org/GNOME/polari/-/merge_requests/329
> +    ./0002-mainWindow-Disconnect-event-handler-on-destroy.patch
> +
> +    # https://gitlab.gnome.org/GNOME/polari/-/merge_requests/330
> +    ./0003-Add-option-to-disable-URL-preview-feature.patch

These three are following https://gitlab.archlinux.org/archlinux/packaging/packages/polari. IMO they are good to have but not necessarily blocking functionality
