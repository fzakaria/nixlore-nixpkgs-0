From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minecraft: drop
Date: Sat, 06 Sep 2025 13:31:47 +0000
Message-ID: <440663.rc2327407377@nixpkgs.nixlore.dev>
In-Reply-To: <440663.patch.560c08f2cc92@nixpkgs.nixlore.dev>
References: <440663@nixpkgs.nixlore.dev> <440663.patch.560c08f2cc92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440663#discussion_r2327407377
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1602,6 +1602,7 @@ mapAliases {
>    mihomo-party = throw "'mihomo-party' has been removed due to upstream license violation"; # Added 2025-08-20
>    mikutter = throw "'mikutter' has been removed because the package was broken and had no maintainers"; # Added 2024-10-01
>    mime-types = mailcap; # Added 2022-01-21
> +  minecraft = throw "'minecraft' has been removed because the package was broken. Consider using 'prismlauncher' instead";

Please add the comment about when this occured
