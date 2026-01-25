From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jhentai, gpt-box, evolve-core, convertall: drop
Date: Sun, 25 Jan 2026 23:51:27 +0000
Message-ID: <483563.rc2726032728@nixpkgs.nixlore.dev>
In-Reply-To: <483563.rc2726010986@nixpkgs.nixlore.dev>
References: <483563@nixpkgs.nixlore.dev> <483563.rc2726010986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483563#discussion_r2726032728
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -795,6 +797,7 @@ mapAliases {
>    goocanvas = warnAlias "'goocanvas' has been renamed to goocanvas_1" goocanvas_1; # Added 2026-01-17
>    gphotos-sync = throw "'gphotos-sync' has been removed, as it was archived upstream due to API changes that ceased its functions"; # Added 2025-11-06
>    gprbuild-boot = throw "'gprbuild-boot' has been renamed to/replaced by 'gnatPackages.gprbuild-boot'"; # Converted to throw 2025-10-27
> +  gpt-box = throw "'gpt-box' has been removed, as it is unmaintained"; # Added 2026-01-25

The upstream was last updated 5 months ago, which isn't too long ago.
