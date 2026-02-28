From: "DarkJaguar91" <DarkJaguar91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] polymath: init at 1.4.0.7
Date: Sat, 28 Feb 2026 20:40:05 +0000
Message-ID: <495100.rc2867867431@nixpkgs.nixlore.dev>
In-Reply-To: <495100.rc2867816068@nixpkgs.nixlore.dev>
References: <495100@nixpkgs.nixlore.dev> <495100.rc2867816068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495100#discussion_r2867867431
X-GitHub-Login: DarkJaguar91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polymath/package.nix b/pkgs/by-name/po/polymath/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +            coreutils
> +            gnugrep
> +          ]
> +        }
> +
> +    # Fix Paths in Desktop file
> +    sed -i -e "s|Exec=.*|Exec=$out/bin/polymath|g" $out/share/applications/polymath.desktop
> +    sed -i -e "s|Icon=.*|Icon=$out/share/pixmaps/polymath.png|g" $out/share/applications/polymath.desktop

Thanks for the info, tested and it is indeed working once I removed the file type as well
https://github.com/user-attachments/assets/cb0e3d40-1458-4c08-a476-4d09f5d2b204
