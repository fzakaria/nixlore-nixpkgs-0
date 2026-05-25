From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: drop/fix packages with 404 github repo
Date: Mon, 25 May 2026 08:45:49 +0000
Message-ID: <523922.rc3297063984@nixpkgs.nixlore.dev>
In-Reply-To: <523922.patch.8df41830ade6@nixpkgs.nixlore.dev>
References: <523922@nixpkgs.nixlore.dev> <523922.patch.8df41830ade6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523922#discussion_r3297063984
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -632,13 +629,13 @@ mapAliases {
> [...]
> -  dontgo403 = throw "`dontgo403` has been renamed to `nomore403`"; # Added 2026-05-24
>    dontRecurseIntoAttrs = warnAlias "dontRecurseIntoAttrs has been removed from pkgs, use `lib.dontRecurseIntoAttrs` instead" lib.dontRecurseIntoAttrs; # Added 2025-10-30
>    dotnetenv = throw "'dotnetenv' has been removed because it was unmaintained in Nixpkgs"; # Added 2025-07-11
>    dotnetfx35 = throw "'dotnetfx35' has been removed because it was unmaintained in Nixpkgs"; # Added 2026-01-27
>    dotnetfx40 = throw "'dotnetfx40' has been removed because it was unmaintained in Nixpkgs"; # Added 2026-01-27
>    dotty = throw "'dotty' has been renamed to/replaced by 'scala_3'"; # Converted to throw 2025-10-27
>    dovecot_fts_xapian = throw "'dovecot_fts_xapian' has been removed because it was unmaintained in Nixpkgs. Consider using dovecot-fts-flatcurve instead"; # Added 2025-08-16
> +  dra-cla = throw "'dra-cla' has been removed due to its GitHub [repo being taken down](https://github.com/github/dmca/blob/master/2026/03/2026-03-12-dramacool.md)"; # Added 2026-05-25

Commit title should be `dra-cla: drop`
