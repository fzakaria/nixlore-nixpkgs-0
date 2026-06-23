From: "neosimsim" <neosimsim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mysql-connector-python: rename from mysql-connector
Date: Tue, 23 Jun 2026 03:33:06 +0000
Message-ID: <534028.rc3456833155@nixpkgs.nixlore.dev>
In-Reply-To: <534028.patch.3a0cd48f0c33@nixpkgs.nixlore.dev>
References: <534028@nixpkgs.nixlore.dev> <534028.patch.3a0cd48f0c33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534028#discussion_r3456833155
X-GitHub-Login: neosimsim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -370,6 +370,7 @@ mapAliases {
>    mullvad-closest = throw "'mullvad-closest' has been removed as it was unmaintained. Consider using 'mullvad-compass' instead."; # Added 2026-01-13
>    multi_key_dict = throw "'multi_key_dict' has been renamed to/replaced by 'multi-key-dict'"; # Converted to throw 2025-10-29
>    mutag = throw "mutag has been removed because it is unmaintained since 2018"; # added 2025-05-25
> +  mysql-connector = mysql-connector-python; # added 2026-06-21

Why this alias instead of an error like with the other packages?
