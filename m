From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] soundfont-generaluser: 2.0.2-unstable-2025-04-21 -> 2.0.3, rename and modernize
Date: Sat, 21 Mar 2026 20:07:17 +0000
Message-ID: <493308.rc2970126385@nixpkgs.nixlore.dev>
In-Reply-To: <493308.patch.552c8cbd2ebf@nixpkgs.nixlore.dev>
References: <493308@nixpkgs.nixlore.dev> <493308.patch.552c8cbd2ebf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493308#discussion_r2970126385
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1778,6 +1771,7 @@ mapAliases {
>    somatic-sniper = throw "somatic-sniper has been removed as it was archived in 2020 and fails to build."; # Added 2025-10-14
>    sonusmix = throw "'sonusmix' has been removed due to lack of maintenance"; # Added 2025-08-27
>    soulseekqt = throw "'soulseekqt' has been removed due to lack of maintenance in Nixpkgs in a long time. Consider using 'nicotine-plus' or 'slskd' instead."; # Added 2025-06-07
> +  soundfont-generaluser = soundfont-generaluser-gs; # Added 2026-02-26

Users should probably be informed about the rename.

```suggestion
  soundfont-generaluser = warnAlias "'soundfont-generaluser' has been renamed to 'soundfont-generaluser-gs'" soundfont-generaluser-gs; # Added 2026-02-26
```
