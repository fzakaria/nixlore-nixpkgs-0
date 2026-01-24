From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] downkyicore: init at 1.0.23
Date: Sat, 24 Jan 2026 04:55:30 +0000
Message-ID: <483252.rc2723632758@nixpkgs.nixlore.dev>
In-Reply-To: <483252.patch.358f36a564f5@nixpkgs.nixlore.dev>
References: <483252@nixpkgs.nixlore.dev> <483252.patch.358f36a564f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483252#discussion_r2723632758
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/downkyicore/package.nix b/pkgs/by-name/do/downkyicore/package.nix
> @@ -0,0 +1,166 @@
> [...]
> +    ''} "$app/Contents/Info.plist"
> +
> +    install -Dm755 ${builtins.toFile "DownKyi" ''
> +      #!/bin/sh
> +      exec "$out/bin/DownKyi" "$@"
> +    ''} "$app/Contents/MacOS/DownKyi"
> +
> +    cp DownKyi/Resources/favicon.ico "$app/Contents/Resources/downkyicore.ico"

macOS does not use ico as an app icon.
