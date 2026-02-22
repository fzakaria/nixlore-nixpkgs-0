From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Remove xfitter
Date: Sun, 22 Feb 2026 10:49:06 +0000
Message-ID: <473642.rc2837584138@nixpkgs.nixlore.dev>
In-Reply-To: <473642.patch.27db79603897@nixpkgs.nixlore.dev>
References: <473642@nixpkgs.nixlore.dev> <473642.patch.27db79603897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473642#discussion_r2837584138
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -303,9 +303,11 @@ mapAliases {
>    apacheAnt = throw "'apacheAnt' has been renamed to/replaced by 'ant'"; # Converted to throw 2025-10-27
>    apacheKafka_3_7 = throw "apacheKafka_2_8 through _3_8 have been removed from nixpkgs as outdated"; # Added 2025-09-27
>    apacheKafka_3_8 = throw "apacheKafka_2_8 through _3_8 have been removed from nixpkgs as outdated"; # Added 2025-09-27
> +  afelgrid = throw "'apfelgrid' have been removed"; # Added 2025-12-23

Ditto
```suggestion
  apfelgrid = throw "'apfelgrid' have been removed"; # Added 2025-12-23
```
