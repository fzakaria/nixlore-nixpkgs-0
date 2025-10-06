From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] structorizer: using freedesktop files from src
Date: Mon, 06 Oct 2025 12:36:12 +0000
Message-ID: <447711.rc2406035972@nixpkgs.nixlore.dev>
In-Reply-To: <447711.patch.b23a51120260@nixpkgs.nixlore.dev>
References: <447711@nixpkgs.nixlore.dev> <447711.patch.b23a51120260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447711#discussion_r2406035972
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/structorizer/package.nix b/pkgs/by-name/st/structorizer/package.nix
> @@ -82,24 +56,16 @@ stdenv.mkDerivation rec {
> [...]
> -      </mime-type>
> -    </mime-info>
> -    EOF
> +    cp freedesktop/mime/packages/structorizer.xml $out/share/mime/packages/
> +    cp freedesktop/applications/structorizer.desktop $out/share/applications/
> 
>      cd src/lu/fisch/${pname}/gui
>      install -vD icons/000_${pname}.png $out/share/icons/hicolor/16x16/apps/${pname}.png

That pname matches here is just coincidence and it should not be substituted like this.
