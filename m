From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tibia-launcher: init at 15.11.34ee73
Date: Sun, 21 Sep 2025 11:01:03 +0000
Message-ID: <440972.rc2366176763@nixpkgs.nixlore.dev>
In-Reply-To: <440972.rc2331899548@nixpkgs.nixlore.dev>
References: <440972@nixpkgs.nixlore.dev> <440972.rc2331899548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440972#discussion_r2366176763
X-GitHub-Login: ghost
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

see https://github.com/NixOS/nixpkgs/issues/208242
