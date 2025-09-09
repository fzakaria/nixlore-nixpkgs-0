From: "fkokosinski" <fkokosinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tibia-launcher: init at 15.11.34ee73
Date: Tue, 09 Sep 2025 19:41:39 +0000
Message-ID: <440972.rc2334599045@nixpkgs.nixlore.dev>
In-Reply-To: <440972.rc2331902335@nixpkgs.nixlore.dev>
References: <440972@nixpkgs.nixlore.dev> <440972.rc2331902335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440972#discussion_r2334599045
X-GitHub-Login: fkokosinski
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

Just making sure, do you mean just the `icoFileToHiColorTheme` line? Or do you mean to move the whole script from `installPhase`?

I'm asking because I've basically followed the convention from here: https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/pr/protege/package.nix#L57
