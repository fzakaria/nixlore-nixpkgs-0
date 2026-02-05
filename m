From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.angr: 9.2.193 -> 9.2.197
Date: Thu, 05 Feb 2026 23:16:13 +0000
Message-ID: <487341.rc2771551493@nixpkgs.nixlore.dev>
In-Reply-To: <487341.patch.9341a2193dd4@nixpkgs.nixlore.dev>
References: <487341@nixpkgs.nixlore.dev> <487341.patch.9341a2193dd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487341#discussion_r2771551493
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -276,6 +276,7 @@ mapAliases {
>    adobe-reader = throw "'adobe-reader' has been removed, as it was broken, outdated and insecure"; # Added 2025-05-31
>    afpfs-ng = throw "'afpfs-ng' has been removed as it was broken and unmaintained for 10 years"; # Added 2025-05-17
>    agrep = throw "'agrep' has been removed due to lack of upstream maintenance. Consider using 'tre' or 'ugrep' instead."; # Added 2025-12-28
> +  ailment = throw "'ailment' has been merged with 'angr'."; # Added 2026-02-04

This looks misplaced. As it's a Python module the alias should be handled in `python-aliases`.
