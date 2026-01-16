From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wpewebkit: init at 2.50.4
Date: Fri, 16 Jan 2026 08:14:55 +0000
Message-ID: <449108.rc2697434051@nixpkgs.nixlore.dev>
In-Reply-To: <449108.patch.b37091ea4b8a@nixpkgs.nixlore.dev>
References: <449108@nixpkgs.nixlore.dev> <449108.patch.b37091ea4b8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449108#discussion_r2697434051
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wp/wpewebkit/package.nix b/pkgs/by-name/wp/wpewebkit/package.nix
> @@ -0,0 +1,192 @@
> [...]
> +  xdg-dbus-proxy,
> +  zlib,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "wpewebkit";
> +  version = "2.50.0";
> +

Please add `outputs` like in `webkitgtk` package. The closure of the `$dev` output is quite large and currently it is part of the primary `out` output.
