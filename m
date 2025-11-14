From: "milomg" <milomg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spoof: drop
Date: Fri, 14 Nov 2025 20:43:16 +0000
Message-ID: <461654.rc2528887637@nixpkgs.nixlore.dev>
In-Reply-To: <461654.patch.396c0e507810@nixpkgs.nixlore.dev>
References: <461654@nixpkgs.nixlore.dev> <461654.patch.396c0e507810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461654#discussion_r2528887637
X-GitHub-Login: milomg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1444,6 +1444,7 @@ mapAliases {
>    spark2014 = throw "'spark2014' has been renamed to/replaced by 'gnatprove'"; # Converted to throw 2025-10-27
>    spidermonkey_91 = throw "'spidermonkey_91 is EOL since 2022/09"; # Added 2025-08-26
>    spotify-unwrapped = throw "'spotify-unwrapped' has been renamed to/replaced by 'spotify'"; # Converted to throw 2025-10-27
> +  spoof = throw "'spoof' has been removed, as it is broken with the latest MacOS versions and is unmaintained upstream"; # Added 2025-11-14

To fix the formatting this should be moved one line up
