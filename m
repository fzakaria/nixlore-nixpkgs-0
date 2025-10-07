From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ardour: remove gtk2 from version 8, drop version 7
Date: Tue, 07 Oct 2025 14:45:30 +0000
Message-ID: <448608.rc2410899461@nixpkgs.nixlore.dev>
In-Reply-To: <448608.patch.c2ba173ee0e5@nixpkgs.nixlore.dev>
References: <448608@nixpkgs.nixlore.dev> <448608.patch.c2ba173ee0e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448608#discussion_r2410899461
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -471,6 +471,7 @@ mapAliases {
>    arcanist = throw "arcanist was removed as phabricator is not supported and does not accept fixes"; # Added 2024-06-07
>    archipelago-minecraft = throw "archipelago-minecraft has been removed, as upstream no longer ships minecraft as a default APWorld."; # Added 2025-07-15
>    archivebox = throw "archivebox has been removed, since the packaged version was stuck on django 3."; # Added 2025-08-01
> +  ardour_7 = throw "ardour_7 has been removed because it relies on gtk2, please use ardour; the latest version."; # Aded 2025-10-04

```suggestion
  ardour_7 = throw "ardour_7 has been removed because it relies on gtk2, please use ardour instead"; # Aded 2025-10-04
```
