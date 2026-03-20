From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neofetch: change drop alias
Date: Fri, 20 Mar 2026 09:32:17 +0000
Message-ID: <501520.rc2964780724@nixpkgs.nixlore.dev>
In-Reply-To: <501520.rc2964448097@nixpkgs.nixlore.dev>
References: <501520@nixpkgs.nixlore.dev> <501520.rc2964448097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501520#discussion_r2964780724
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1387,7 +1387,7 @@ mapAliases {
>    nekoray = lib.warnOnInstantiate "nekoray has been renamed to throne" throne; # Added 2025-11-10
>    neo4j-desktop = throw "neo4j-desktop has been removed as it was out-of-date"; # Added 2025-11-01
>    neocities-cli = throw "'neocities-cli' has been renamed to/replaced by 'neocities'"; # Converted to throw 2025-10-27
> -  neofetch = throw "'neofetch' has been removed because it is unmaintained upstream. Consider using 'fastfetch' instead."; # Added 2026-03-02
> +  neofetch = throw "'neofetch' has been removed because it is unmaintained upstream. Consider using 'neowofetch' provided by the hyfetch package instead."; # Added 2026-03-02

Yes agree
