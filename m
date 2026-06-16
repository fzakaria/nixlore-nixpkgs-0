From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polonium: reinit at 1.1
Date: Tue, 16 Jun 2026 00:47:28 +0000
Message-ID: <532117.rc3417444835@nixpkgs.nixlore.dev>
In-Reply-To: <532117.patch.058d789545a6@nixpkgs.nixlore.dev>
References: <532117@nixpkgs.nixlore.dev> <532117.patch.058d789545a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532117#discussion_r3417444835
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polonium/package.nix b/pkgs/by-name/po/polonium/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    mkdir -p $out/share/kwin/scripts/polonium
> +    cp -a pkg/. $out/share/kwin/scripts/polonium
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Auto-tiler that uses KWin 6.0+ tiling functionality";

adding meta homepage would be nice

as well as downloadPage maybe
