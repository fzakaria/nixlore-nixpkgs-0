From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/seafile: drop
Date: Tue, 02 Sep 2025 13:30:04 +0000
Message-ID: <435059.rc2316104998@nixpkgs.nixlore.dev>
In-Reply-To: <435059.rc2316095791@nixpkgs.nixlore.dev>
References: <435059@nixpkgs.nixlore.dev> <435059.rc2316095791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435059#discussion_r2316104998
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -2103,6 +2103,8 @@ mapAliases {
>    scitoken-cpp = scitokens-cpp; # Added 2024-02-12
>    scry = throw "'scry' has been removed as it was archived upstream. Use 'crystalline' instead"; # Added 2025-02-12
>    scudcloud = throw "'scudcloud' has been removed as it was archived by upstream"; # Added 2025-07-24
> +  seafile-server = throw "'seafile-server' has been removed as it is unmaintained and no longer supported upstream"; # Added 2025-08-21
> +  seahub = throw "'seahub' has been removed as it is unmaintained and no longer supported upstream"; # Added 2025-08-21

I think we just need to look at two different things:
- You, @melvyn2, decided to not maintain this package anymore, because it only supports docker upstream.
- We, the Nixpkgs project, decided to drop the package because it is now unmaintained.

For the project, the docker thing doesn't play a role. Does that make sense?
