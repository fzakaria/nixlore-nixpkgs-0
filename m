From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/river: init, kwm: init at 0.3.0, kwim: init at 0.2.0
Date: Tue, 20 Oct 2026 05:07:26 +0000
Message-ID: <550395.rc4321649955@nixpkgs.nixlore.dev>
In-Reply-To: <550395.patch.08fb2de605ed@nixpkgs.nixlore.dev>
References: <550395@nixpkgs.nixlore.dev> <550395.patch.08fb2de605ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550395#discussion_r4321649955
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1343,7 +1343,6 @@ mapAliases {
>    kubo-migrator-all-fs-repo-migrations = throw "'kubo-migrator-all-fs-repo-migrations' has been renamed to/replaced by 'kubo-fs-repo-migrations'"; # Converted to throw 2025-10-27
>    kup = throw "'kup' has been removed due to outdated KF5 dependencies. A Qt6 version is available at 'kdePackages.kup'."; # Added 2026-05-01
>    kwalletcli = throw "'kwalletcli' has been removed, as Plasma 5 has reached end of life. A Qt6 version is available at 'kdePackages.kwallet' with the application 'kwallet-query'."; # Added 2026-05-14
> -  kwm = throw "'kwm' has been removed since upstream is a 404"; # Added 2025-12-21

Nice catch, I would’ve never thought to remove this. How did you find it?
