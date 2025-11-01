From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neo4j-desktop: drop
Date: Sat, 01 Nov 2025 22:58:56 +0000
Message-ID: <454292.rc2483986854@nixpkgs.nixlore.dev>
In-Reply-To: <454292.patch.0687a8b44e75@nixpkgs.nixlore.dev>
References: <454292@nixpkgs.nixlore.dev> <454292.patch.0687a8b44e75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454292#discussion_r2483986854
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1049,6 +1049,7 @@ mapAliases {
>    ncdu_2 = throw "'ncdu_2' has been renamed to/replaced by 'ncdu'"; # Converted to throw 2025-10-27
>    neardal = throw "neardal has been removed because it has been marked as broken since at least November 2024."; # Added 2025-09-29
>    neocities-cli = throw "'neocities-cli' has been renamed to/replaced by 'neocities'"; # Converted to throw 2025-10-27
> +  neo4j-desktop = throw "neo4j-desktop has been removed as it was out-of-date"; # Added 2025-11-01

should be above neocities-cli
