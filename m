From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shadps4: 0.13.0 -> 0.15.0, shadps4-qtlauncher: init at 224
Date: Sun, 01 Mar 2026 00:57:17 +0000
Message-ID: <474696.rc2868093235@nixpkgs.nixlore.dev>
In-Reply-To: <474696.rc2830402033@nixpkgs.nixlore.dev>
References: <474696@nixpkgs.nixlore.dev> <474696.rc2830402033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474696#discussion_r2868093235
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shadps4/emulator.nix b/pkgs/by-name/sh/shadps4/emulator.nix
> @@ -0,0 +1,160 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -D -t $out/bin shadps4
> +    install -Dm644 $src/.github/shadps4.png $out/share/icons/hicolor/512x512/apps/net.shadps4.shadPS4.png
> +    install -Dm644 -t $out/share/applications $src/dist/net.shadps4.shadPS4.desktop
> +    install -Dm644 -t $out/share/metainfo $src/dist/net.shadps4.shadPS4.metainfo.xml

You may need to adjust the relative directory.
