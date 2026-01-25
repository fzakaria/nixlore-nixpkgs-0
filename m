From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noctalia-shell: 4.1.1 -> 4.2.5
Date: Sun, 25 Jan 2026 05:35:32 +0000
Message-ID: <483293.rc2724949541@nixpkgs.nixlore.dev>
In-Reply-To: <483293.rc2724620154@nixpkgs.nixlore.dev>
References: <483293@nixpkgs.nixlore.dev> <483293.rc2724620154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483293#discussion_r2724949541
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noctalia-shell/package.nix b/pkgs/by-name/no/noctalia-shell/package.nix
> @@ -91,11 +89,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      ln -s ${quickshell}/bin/qs $out/bin/noctalia-shell
>  
>      cp -R \
> -      Assets Bin Commons CREDITS.md Helpers Modules Services Shaders Widgets shell.qml \
> +      Assets Commons CREDITS.md Helpers Modules Services Shaders Widgets shell.qml \

Done.
