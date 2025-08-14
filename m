From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] home-assistant: 2025.8.0 -> 2025.8.1
Date: Thu, 14 Aug 2025 11:22:46 +0000
Message-ID: <432915.rc2276347924@nixpkgs.nixlore.dev>
In-Reply-To: <432915.rc2275798551@nixpkgs.nixlore.dev>
References: <432915@nixpkgs.nixlore.dev> <432915.rc2275798551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432915#discussion_r2276347924
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/update-component-packages.py b/pkgs/servers/home-assistant/update-component-packages.py
> @@ -1,5 +1,5 @@
>  #! /usr/bin/env nix-shell
> -#! nix-shell -i python3 -p "python3.withPackages (ps: with ps; [ packaging rich ])" -p pyright ruff isort
> +#! nix-shell -i python3 -p "python3.withPackages (ps: with ps; [ packaging rich ])" -p pyright ruff isort nixfmt

I don't know. There is #325793 which added the file to .gitignore. I didn't read through it, but it refers to some other issues / PRs.. I assume this would have been controversial? Dunno.

I think it should really be set up by default. It's annoying to have to do it manually. If you're not running direnv, it won't bother you anyway.
