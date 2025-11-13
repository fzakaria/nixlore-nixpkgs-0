From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cubyz: init at 0.4.2
Date: Thu, 13 Nov 2025 08:20:05 +0000
Message-ID: <455683.rc2522239421@nixpkgs.nixlore.dev>
In-Reply-To: <455683.rc2521652516@nixpkgs.nixlore.dev>
References: <455683@nixpkgs.nixlore.dev> <455683.rc2521652516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455683#discussion_r2522239421
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cubyz/package.nix b/pkgs/by-name/cu/cubyz/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +    printf "
> +      [Desktop Entry]
> +      Name=Cubyz
> +      Exec=$out/bin/Cubyz
> +      Icon=$out/assets/cubyz/logo.png
> +      Type=Application
> +      Categories=Game;
> +    " > $out/cubyz.desktop

Why isn't it $out/share/applications/cubyz.desktop?
