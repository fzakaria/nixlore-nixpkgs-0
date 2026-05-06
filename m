From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anime-downloader: drop
Date: Wed, 06 May 2026 21:57:21 +0000
Message-ID: <516121.rc3197750068@nixpkgs.nixlore.dev>
In-Reply-To: <516121.patch.ee5beedf96dd@nixpkgs.nixlore.dev>
References: <516121@nixpkgs.nixlore.dev> <516121.patch.ee5beedf96dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516121#discussion_r3197750068
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -298,6 +298,7 @@ mapAliases {
>    androidndkPkgs_25 = throw "androidndkPkgs_25 has been removed, as it is EOL"; # Added 2025-08-09
>    androidndkPkgs_26 = throw "androidndkPkgs_26 has been removed, as it is EOL"; # Added 2025-08-09
>    anew = throw "'anew' has been removed, as it has been unmaintained upstream since March 2022"; # Added 2026-01-01
> +  anime-downloader = throw "'anime-downloader' has been removed as it was broken and unmaintained. Consider using 'animedl' instead"; # Added 2026-05-03

Wrong package name
```suggestion
  anime-downloader = throw "'anime-downloader' has been removed as it was broken and unmaintained. Consider using 'animdl' instead"; # Added 2026-05-03
```
