From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] joplin-cli: migrate from nodePackages
Date: Tue, 04 Nov 2025 15:41:53 +0000
Message-ID: <457963.rc2491027596@nixpkgs.nixlore.dev>
In-Reply-To: <457963.patch.4f2c8f225774@nixpkgs.nixlore.dev>
References: <457963@nixpkgs.nixlore.dev> <457963.patch.4f2c8f225774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457963#discussion_r2491027596
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -727,6 +727,7 @@ mapAliases {
>    jdk24_headless = throw "OpenJDK 24 was removed as it has reached its end of life"; # Added 2025-10-04
>    jikespg = throw "'jikespg' has been removed due to lack of maintenance upstream."; # Added 2025-06-10
>    jing = jing-trang; # Added 2025-09-18
> +  joplin = joplin-cli; # Added 2025-11-03

I think only Homebrew calls it joplin-cli: https://repology.org/project/joplin/versions
But afaik only the AUR calls it joplin. So I guess both are fine.
