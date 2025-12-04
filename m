From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tracker: init at 0.1.15
Date: Thu, 04 Dec 2025 05:49:08 +0000
Message-ID: <467625.rc2587663402@nixpkgs.nixlore.dev>
In-Reply-To: <467625.patch.7531442da143@nixpkgs.nixlore.dev>
References: <467625@nixpkgs.nixlore.dev> <467625.patch.7531442da143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467625#discussion_r2587663402
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1580,7 +1580,6 @@ mapAliases {
>    tomcat_connectors = throw "'tomcat_connectors' has been renamed to/replaced by 'apacheHttpdPackages.mod_jk'"; # Converted to throw 2025-10-27
>    tooling-language-server = deputy; # Added 2025-06-22
>    tor-browser-bundle-bin = throw "'tor-browser-bundle-bin' has been renamed to/replaced by 'tor-browser'"; # Converted to throw 2025-10-27
> -  tracker = throw "'tracker' has been renamed to/replaced by 'tinysparql'"; # Converted to throw 2025-10-27

I'm concerned that this might be a little too close, so users will silently install packages they don't need. Maybe we can call it satellite-tracker first?
