From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] browser-sync: init at 3.0.3
Date: Wed, 11 Mar 2026 11:01:05 +0000
Message-ID: <487195.rc2917575105@nixpkgs.nixlore.dev>
In-Reply-To: <487195.rc2905810177@nixpkgs.nixlore.dev>
References: <487195@nixpkgs.nixlore.dev> <487195.rc2905810177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487195#discussion_r2917575105
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
> @@ -94,7 +94,7 @@ mapAliases {
>    bower = throw "bower was removed because it was deprecated"; # added 2025-09-17
>    inherit (pkgs) bower2nix; # added 2024-08-23
>    browserify = throw "browserify has been removed because it was unmaintained in nixpkgs"; # Added 2026-03-01
> -  browser-sync = throw "'browser-sync' has been removed because it was unmaintained in nixpkgs"; # Added 2026-01-26
> +  browser-sync = throw "'nodePackages.browser-sync' has been replaced by 'browser-sync' at top level"; # Added 2026-01-26

Done.
