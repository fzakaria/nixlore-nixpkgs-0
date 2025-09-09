From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tibia-launcher: init at 15.11.34ee73
Date: Tue, 09 Sep 2025 23:37:31 +0000
Message-ID: <440972.rc2335095942@nixpkgs.nixlore.dev>
In-Reply-To: <440972.rc2331902335@nixpkgs.nixlore.dev>
References: <440972@nixpkgs.nixlore.dev> <440972.rc2331902335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440972#discussion_r2335095942
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tibia-launcher/package.nix b/pkgs/by-name/ti/tibia-launcher/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +          libxslt
> +          xorg.libxkbfile
> +        ]);
> +    }
> +  );
> +
> +  installPhase = ''
> +    icoFileToHiColorTheme tibia.ico tibia $out

Then there is no need to modify it
