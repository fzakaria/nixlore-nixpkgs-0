From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] witsy: init at 2.14.0
Date: Tue, 23 Sep 2025 06:20:03 +0000
Message-ID: <445258.rc2371274890@nixpkgs.nixlore.dev>
In-Reply-To: <445258.patch.cafbb6ba8abe@nixpkgs.nixlore.dev>
References: <445258@nixpkgs.nixlore.dev> <445258.patch.cafbb6ba8abe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445258#discussion_r2371274890
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/witsy/package.nix b/pkgs/by-name/wi/witsy/package.nix
> @@ -0,0 +1,123 @@
> [...]
> +
> +    # Wrap electron
> +    makeWrapper ${electron}/bin/electron $out/bin/witsy \
> +      --add-flags $out/share/witsy \
> +      --set ELECTRON_IS_PACKAGED 1
> +
> +    # Desktop file
> +    cp ${desktopItem}/share/applications/* $out/share/applications/

use copyDesktopItems
