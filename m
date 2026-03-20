From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neofetch: change drop alias
Date: Fri, 20 Mar 2026 07:59:31 +0000
Message-ID: <501520.rc2964448097@nixpkgs.nixlore.dev>
In-Reply-To: <501520.patch.b9e89aab3d32@nixpkgs.nixlore.dev>
References: <501520@nixpkgs.nixlore.dev> <501520.patch.b9e89aab3d32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501520#discussion_r2964448097
X-GitHub-Login: nullcubee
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

Should probably continue to suggest fastfetch and specify that neowofetch is an updated fork:
```suggestion
  neofetch = throw "'neofetch' has been removed because it is unmaintained upstream. Consider using the updated fork 'neowofetch' provided by the 'hyfetch' package, or the alternative 'fastfetch' instead."; # Added 2026-03-02
```
