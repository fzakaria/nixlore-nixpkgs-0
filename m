From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shadps4: 0.13.0 -> 0.15.0, shadps4-qtlauncher: init at 224
Date: Sat, 16 May 2026 00:19:20 +0000
Message-ID: <474696.rc3251622230@nixpkgs.nixlore.dev>
In-Reply-To: <474696.rc3249473268@nixpkgs.nixlore.dev>
References: <474696@nixpkgs.nixlore.dev> <474696.rc3249473268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474696#discussion_r3251622230
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shadps4-qt/package.nix b/pkgs/by-name/sh/shadps4-qt/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +    runHook preInstall
> +
> +    mkdir -p $out/{bin,share}
> +    ln -s ${lib.getExe shadps4} $out/bin
> +
> +    install -Dm644 $src/.github/shadps4.png $out/share/icons/hicolor/512x512/apps/net.shadps4.shadPS4.png
> +    install -Dm644 -t $out/share/applications $src/dist/net.shadps4.shadps4-qtlauncher.desktop
> +    install -Dm644 -t $out/share/metainfo $src/dist/net.shadps4.shadps4-qtlauncher.metainfo.xml

Done
