From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove packages which depend on freeimage
Date: Sat, 23 Aug 2025 15:46:57 +0000
Message-ID: <427558.rc2296167399@nixpkgs.nixlore.dev>
In-Reply-To: <427558.patch.c5557de2a4f8@nixpkgs.nixlore.dev>
References: <427558@nixpkgs.nixlore.dev> <427558.patch.c5557de2a4f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427558#discussion_r2296167399
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -2030,6 +2039,7 @@ mapAliases {
>    transcode = throw "transcode has been removed as it is unmaintained"; # Added 2024-12-11
>    transfig = fig2dev; # Added 2022-02-15
>    transifex-client = transifex-cli; # Added 2023-12-29
> +  trenchbroom = throw "trenchbroom was removed due to numerous vulnerabilities in freeimage";

Please add the date to each of these, similar to all the other aliases.
