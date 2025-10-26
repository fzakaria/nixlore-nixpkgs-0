From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] aliases: cleanups and keep-sorted
Date: Sun, 26 Oct 2025 08:27:59 +0000
Message-ID: <455735.rc2463318224@nixpkgs.nixlore.dev>
In-Reply-To: <455735.patch.48ce0739044b@nixpkgs.nixlore.dev>
References: <455735@nixpkgs.nixlore.dev> <455735.patch.48ce0739044b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455735#discussion_r2463318224
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -368,51 +368,49 @@ mapAliases {
>    # Added 2018-07-16 preserve, reason: forceSystem should not be used directly in Nixpkgs.
>    forceSystem = system: _: (import self.path { localSystem = { inherit system; }; });
>  
> -  ### _ ###
> +  # When the nixops_unstable alias is removed, nixops_unstable_minimal can be renamed to nixops_unstable.

Let's remove this outdated comment in a commit before (again, to make the sorting commit entirely reproducible)
