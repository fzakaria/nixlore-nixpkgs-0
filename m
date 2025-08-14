From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] home-assistant: 2025.8.0 -> 2025.8.1
Date: Thu, 14 Aug 2025 10:34:17 +0000
Message-ID: <432915.rc2276245081@nixpkgs.nixlore.dev>
In-Reply-To: <432915.rc2275798551@nixpkgs.nixlore.dev>
References: <432915@nixpkgs.nixlore.dev> <432915.rc2275798551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432915#discussion_r2276245081
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/update-component-packages.py b/pkgs/servers/home-assistant/update-component-packages.py
> @@ -1,5 +1,5 @@
>  #! /usr/bin/env nix-shell
> -#! nix-shell -i python3 -p "python3.withPackages (ps: with ps; [ packaging rich ])" -p pyright ruff isort
> +#! nix-shell -i python3 -p "python3.withPackages (ps: with ps; [ packaging rich ])" -p pyright ruff isort nixfmt

It did not find nixfmt, when I ran it. That's why I added it back. I'm not manually attaching to the shell in the repo root, if that's what you're asking.
