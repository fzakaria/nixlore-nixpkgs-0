From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] downkyicore: init at 1.0.23
Date: Sun, 08 Feb 2026 02:02:03 +0000
Message-ID: <483252.rc2778380829@nixpkgs.nixlore.dev>
In-Reply-To: <483252.patch.358f36a564f5@nixpkgs.nixlore.dev>
References: <483252@nixpkgs.nixlore.dev> <483252.patch.358f36a564f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483252#discussion_r2778380829
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/downkyicore/package.nix b/pkgs/by-name/do/downkyicore/package.nix
> @@ -0,0 +1,148 @@
> [...]
> +      favicon_*_128x128x32.png \
> +      $out/share/icons/hicolor/128x128/apps/downkyicore.png
> +  ''
> +  + lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    app="$out/Applications/DownKyi.app"
> +    mkdir -p "$app/Contents/MacOS" "$app/Contents/Resources"
> +
> +    install -Dm644 ${./Info.plist} "$app/Contents/Info.plist"

Can you add a comment with the source of the plist file?
