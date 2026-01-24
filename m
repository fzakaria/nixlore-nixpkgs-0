From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] downkyicore: init at 1.0.23
Date: Sat, 24 Jan 2026 05:06:49 +0000
Message-ID: <483252.rc2723640311@nixpkgs.nixlore.dev>
In-Reply-To: <483252.rc2723632758@nixpkgs.nixlore.dev>
References: <483252@nixpkgs.nixlore.dev> <483252.rc2723632758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483252#discussion_r2723640311
X-GitHub-Login: mio-aotearoa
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

my macbook recognized this ico and displayed it correctly
