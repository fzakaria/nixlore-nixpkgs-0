From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aliases: correct extra "throw", add missing dates
Date: Sun, 14 Sep 2025 16:41:48 +0000
Message-ID: <442683.rc2347430932@nixpkgs.nixlore.dev>
In-Reply-To: <442683.rc2347253195@nixpkgs.nixlore.dev>
References: <442683@nixpkgs.nixlore.dev> <442683.rc2347253195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442683#discussion_r2347430932
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -414,15 +414,15 @@ mapAliases {
> [...]
>    afpfs-ng = throw "'afpfs-ng' has been removed as it was broken and unmaintained for 10 years"; # Added 2025-05-17
> -  agda-pkg = throw "agda-pkg has been removed due to being unmaintained"; # Added 2024-09-10"
> +  agda-pkg = throw "agda-pkg has been removed due to being unmaintained"; # Added 2024-09-10
>    ajour = throw "ajour has been removed, the project was archived upstream on 2024-09-17."; # Added 2025-03-12
>    akkoma-emoji = recurseIntoAttrs {
>      blobs_gg = lib.warnOnInstantiate "'akkoma-emoji.blobs_gg' has been renamed to 'blobs_gg'" blobs_gg; # Added 2025-03-14
> -  };
> +  }; # Added 2025-03-14

As far as I remember, no benefit. Removed.
