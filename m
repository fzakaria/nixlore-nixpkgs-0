From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sgdboop: 1.3.2 -> 1.4.2
Date: Sun, 02 Aug 2026 00:33:27 +0000
Message-ID: <546367.rc3697037899@nixpkgs.nixlore.dev>
In-Reply-To: <546367.rc3696633217@nixpkgs.nixlore.dev>
References: <546367@nixpkgs.nixlore.dev> <546367.rc3696633217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546367#discussion_r3697037899
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sg/sgdboop/package.nix b/pkgs/by-name/sg/sgdboop/package.nix
> @@ -9,27 +9,24 @@
> [...]
> +    install -Dm644 res/linux/com.steamgriddb.SGDBoop.desktop \
> +      $out/share/applications/com.steamgriddb.SGDBoop.desktop
>  
> -  postInstall = ''
> -    rm -r "$out/share/metainfo"
> +    install -Dm444 res/com.steamgriddb.SGDBoop.svg \
> +      $out/share/icons/hicolor/scalable/apps/com.steamgriddb.SGDBoop.svg
>    '';

thanks, i've seen this before but never knew what it did or if it was required. i've added them as requested and also bumped ver again to 1.4.2. anything else?
