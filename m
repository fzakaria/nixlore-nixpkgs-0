From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodePackages{,_latest}: drop and throw
Date: Wed, 04 Mar 2026 01:22:12 +0000
Message-ID: <496365.rc2881308853@nixpkgs.nixlore.dev>
In-Reply-To: <496365.rc2880861863@nixpkgs.nixlore.dev>
References: <496365@nixpkgs.nixlore.dev> <496365.rc2880861863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496365#discussion_r2881308853
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1443,6 +1443,9 @@ mapAliases {
>    nixosTest = throw "'nixosTest' has been renamed to/replaced by 'testers.nixosTest'"; # Converted to throw 2025-10-27
>    nixStable = throw "'nixStable' has been renamed to/replaced by 'nixVersions.stable'"; # Converted to throw 2025-10-27
>    nm-tray = throw "'nm-tray' has been removed, as it only works with Plasma 5"; # Added 2025-08-30
> +  node2nix = throw "node2nix has been removed because it was only used to maintain the now-removed nodePackages set. Use the regular builders in nixpkgs instead"; # Added 2026-03-03

Good call.
