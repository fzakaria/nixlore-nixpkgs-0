From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flarum_2: init at 2.0.0
Date: Tue, 13 Oct 2026 10:24:42 +0000
Message-ID: <573541.rc4257475830@nixpkgs.nixlore.dev>
In-Reply-To: <573541.patch.cbab75cd5edb@nixpkgs.nixlore.dev>
References: <573541@nixpkgs.nixlore.dev> <573541.patch.cbab75cd5edb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573541#discussion_r4257475830
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -876,6 +876,7 @@ mapAliases {
>    fishy = throw "'fishy' has been removed because it was unmaintained upstream"; # Added 2026-08-18
>    fit-trackee = throw "'fit-trackee' has been renamed to/replaced by 'fittrackee'"; # Converted to throw 2025-10-27
>    fixup_yarn_lock = throw "`fixup_yarn_lock` has been removed, please use `fixup-yarn-lock` instead."; # Added 2026-04-25
> +  flarum = throw "'flarum' has been split into 'flarum_1' and 'flarum_2'. Upgrading from 1.x to 2.x migrates the database irreversibly, so pick one explicitly, e.g. 'services.flarum.package = pkgs.flarum_1;'."; # Added 2026-10-13

should we keep flarum attribute that points to "reasonable" version at the time ?
