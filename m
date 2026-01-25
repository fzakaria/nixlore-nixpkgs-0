From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openscreen: init at 1.1.0
Date: Sun, 25 Jan 2026 15:29:54 +0000
Message-ID: <483633.rc2725627931@nixpkgs.nixlore.dev>
In-Reply-To: <483633.patch.5b2d48f1a1c9@nixpkgs.nixlore.dev>
References: <483633@nixpkgs.nixlore.dev> <483633.patch.5b2d48f1a1c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483633#discussion_r2725627931
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openscreen/package.nix b/pkgs/by-name/op/openscreen/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +    makeWrapper
> +    copyDesktopItems
> +  ];
> +
> +  env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
> +
> +  patches = [
> +    ./electron-avoid-phantomjs.patch

Maybe add a comment explaining why this is necessary since it's not incredibly clear just from the filename alone
