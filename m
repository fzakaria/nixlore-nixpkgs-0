From: "c4patino" <c4patino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tibia-launcher: init at 15.11.34ee73
Date: Tue, 09 Sep 2025 13:36:50 +0000
Message-ID: <440972.rc2333652830@nixpkgs.nixlore.dev>
In-Reply-To: <440972.rc2331899548@nixpkgs.nixlore.dev>
References: <440972@nixpkgs.nixlore.dev> <440972.rc2331899548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440972#discussion_r2333652830
X-GitHub-Login: c4patino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tibia-launcher/package.nix b/pkgs/by-name/ti/tibia-launcher/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +      name = pname;
> +      exec = "Tibia";
> +      icon = "tibia";
> +      categories = [ "Game" ];
> +    })
> +  ];
> +
> +  meta = with lib; {

I think `with lib;` is fine here. Especially since there is a licenses and maintainers call inside meta.
