From: "Nyxvectar" <Nyxvectar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dingtalk: init linux at 8.1.0.6021101 and darwin at 8.2.10
Date: Wed, 01 Oct 2025 01:00:01 +0000
Message-ID: <431371.rc2393178239@nixpkgs.nixlore.dev>
In-Reply-To: <431371.rc2393150750@nixpkgs.nixlore.dev>
References: <431371@nixpkgs.nixlore.dev> <431371.rc2393150750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431371#discussion_r2393178239
X-GitHub-Login: Nyxvectar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dingtalk/package.nix b/pkgs/by-name/di/dingtalk/package.nix
> @@ -0,0 +1,183 @@
> [...]
> +    libglvnd
> +    udev
> +    libuuid
> +    libappindicator-gtk3
> +    libdbusmenu-gtk3
> +    gtk2-x11
> +    gnome2.gtkglext
> +    openssl_1_1


> It appears that DingTalk depends on an older version of OpenLDAP (maybe just openldap 2.4) Additionally, the `pangox` isn't provided by the `pango` package, and `pangox` has been obsolete for quite some time. These 2 missing need to be solved, but the last update of their sources in this certain version ~can be tracked to 2014 and 2015 or earlier~ ? ?

Yes, and `export NIXPKGS_ALLOW_INSECURE=1` was needed build locally. If auto-patchelf was right, then dingtalk pointed a certain version of them, and the newers didn't work while testing.
