From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] aliases: cleanups and keep-sorted
Date: Sun, 26 Oct 2025 08:24:39 +0000
Message-ID: <455735.rc2463312872@nixpkgs.nixlore.dev>
In-Reply-To: <455735.patch.48ce0739044b@nixpkgs.nixlore.dev>
References: <455735@nixpkgs.nixlore.dev> <455735.patch.48ce0739044b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455735#discussion_r2463312872
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1221,85 +1203,86 @@ mapAliases {
> [...]
> +  istatmenus = throw "istatmenus has beend renamed to istat-menus"; # Added 2025-05-05
>    itktcl = tclPackages.itktcl; # Added 2024-10-02
>    itpp = throw "itpp has been removed, as it was broken"; # Added 2025-08-25
>    iv = throw "iv has been removed as it was no longer required for neuron and broken"; # Added 2025-04-18
>    ix = throw "ix has been removed from Nixpkgs, as the ix.io pastebin has been offline since Dec. 2023"; # Added 2025-04-11
> -
> -  ### J ###
> -

Let's remove all the headers in a separate commit before, so that the "keep-sorted" commit is entirely reproducible.
