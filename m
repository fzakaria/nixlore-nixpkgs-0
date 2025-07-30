From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filius: init at 2.9.4
Date: Wed, 30 Jul 2025 00:59:54 +0000
Message-ID: <429463.rc2241313101@nixpkgs.nixlore.dev>
In-Reply-To: <429463.rc2241308391@nixpkgs.nixlore.dev>
References: <429463@nixpkgs.nixlore.dev> <429463.rc2241308391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429463#discussion_r2241313101
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filius/package.nix b/pkgs/by-name/fi/filius/package.nix
> @@ -0,0 +1,101 @@
> +# taken from https://discourse.nixos.org/t/packaging-maven-project/47000
> +{
> +  lib,
> +  jre,
> +  makeWrapper,
> +  copyDesktopItems,
> +  makeDesktopItem,

ah, this stuck around from when we did not yet use the provided .desktop file
