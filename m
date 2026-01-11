From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] various: remove by-name overrides
Date: Sun, 11 Jan 2026 17:42:06 +0000
Message-ID: <474456.rc2679962346@nixpkgs.nixlore.dev>
In-Reply-To: <474456.rc2679579000@nixpkgs.nixlore.dev>
References: <474456@nixpkgs.nixlore.dev> <474456.rc2679579000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474456#discussion_r2679962346
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glib/package.nix b/pkgs/by-name/gl/glib/package.nix
> @@ -45,6 +45,7 @@
>  assert stdenv.hostPlatform.isLinux -> util-linuxMinimal != null;
>  
>  let
> +  dbus' = dbus.override { enableSystemd = false; };

fixed it :+1:
