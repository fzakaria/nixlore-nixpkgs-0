From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sourceHanPackages: move packages to toplevel only
Date: Tue, 04 Nov 2025 07:24:37 +0000
Message-ID: <437190.rc2488979931@nixpkgs.nixlore.dev>
In-Reply-To: <437190.patch.b0c0edfd73e4@nixpkgs.nixlore.dev>
References: <437190@nixpkgs.nixlore.dev> <437190.patch.b0c0edfd73e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437190#discussion_r2488979931
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1385,6 +1384,13 @@ mapAliases {
> [...]
>    source-han-serif-traditional-chinese = throw "'source-han-serif-traditional-chinese' has been renamed to/replaced by 'source-han-serif'"; # Converted to throw 2025-10-27
> +  sourceHanPackages.mono = source-han-mono; # Added 2025-11-03
> +  sourceHanPackages.sans = source-han-sans; # Added 2025-11-03
> +  sourceHanPackages.sans-vf-otf = source-han-sans-vf-otf; # Added 2025-11-03
> +  sourceHanPackages.sans-vf-ttf = source-han-sans-vf-ttf; # Added 2025-11-03
> +  sourceHanPackages.serif = source-han-serif; # Added 2025-11-03
> +  sourceHanPackages.serif-vf-otf = source-han-serif-vf-otf; # Added 2025-11-03
> +  sourceHanPackages.serif-vf-ttf = source-han-serif-vf-ttf; # Added 2025-11-03

Since we recently reworked all the aliases, please add warnings here as well, with, I think, `warnAlias` or something (defined at the top of the file).
