From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tibia-launcher: init at 15.11.34ee73
Date: Tue, 09 Sep 2025 03:17:10 +0000
Message-ID: <440972.rc2331899787@nixpkgs.nixlore.dev>
In-Reply-To: <440972.patch.a9181be3786c@nixpkgs.nixlore.dev>
References: <440972@nixpkgs.nixlore.dev> <440972.patch.a9181be3786c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440972#discussion_r2331899787
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tibia-launcher/package.nix b/pkgs/by-name/ti/tibia-launcher/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +      exec = "Tibia";
> +      icon = "tibia";
> +      categories = [ "Game" ];
> +    })
> +  ];
> +
> +  meta = with lib; {
> +    description = "Tibia - Free Multiplayer Online Role Playing Game";

```suggestion
    description = "Multiplayer Online Role Playing Game";
```
