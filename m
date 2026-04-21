From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] polymath: init at 1.4.0.7
Date: Tue, 21 Apr 2026 04:40:52 +0000
Message-ID: <495100.rc3115061475@nixpkgs.nixlore.dev>
In-Reply-To: <495100.rc3034779140@nixpkgs.nixlore.dev>
References: <495100@nixpkgs.nixlore.dev> <495100.rc3034779140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495100#discussion_r3115061475
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polymath/package.nix b/pkgs/by-name/po/polymath/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +            xprop
> +          ]
> +        }
> +
> +    # Fix Paths in Desktop file
> +    sed -i -e "s|Exec=.*|Exec=$out/bin/polymath|g" $out/share/applications/polymath.desktop
> +    sed -i -e "s|Icon=.*|Icon=polymath|g" $out/share/applications/polymath.desktop
> +

Same here: https://github.com/NixOS/nixpkgs/pull/495100#discussion_r3115060981
