From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] various: move qt6 applications to by-name (easy cases)
Date: Thu, 22 Jan 2026 23:07:32 +0000
Message-ID: <476463.rc2718965100@nixpkgs.nixlore.dev>
In-Reply-To: <476463.rc2658765967@nixpkgs.nixlore.dev>
References: <476463@nixpkgs.nixlore.dev> <476463.rc2658765967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476463#discussion_r2718965100
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1098,6 +1098,7 @@ mapAliases {
>    minetest-touch = throw "'minetest-touch' has been renamed to/replaced by 'luanti-client'"; # Converted to throw 2025-10-27
>    minetestclient = throw "'minetestclient' has been renamed to/replaced by 'luanti-client'"; # Converted to throw 2025-10-27
>    minetestserver = throw "'minetestserver' has been renamed to/replaced by 'luanti-server'"; # Converted to throw 2025-10-27
> +  minizincide = throw "'minizincide' has been renamed to 'minizinc-ide'"; # Added 2026-01-03

I agree with renaming, I think this could be a softer `warnAlias` instead of throwing immediately.
