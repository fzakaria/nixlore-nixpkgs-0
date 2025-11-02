From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: mark failing packages as broken
Date: Sun, 02 Nov 2025 10:21:13 +0000
Message-ID: <451447.rc2484726862@nixpkgs.nixlore.dev>
In-Reply-To: <451447.patch.1d6417784e14@nixpkgs.nixlore.dev>
References: <451447@nixpkgs.nixlore.dev> <451447.patch.1d6417784e14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451447#discussion_r2484726862
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/indradb/default.nix b/pkgs/development/tools/database/indradb/default.nix
> @@ -15,6 +15,9 @@ let
>    };
>  
>    meta = with lib; {
> +    # Marked broken 2025-11-01 because it has failed on Hydra for nearly a year.
> +    broken = true;
> +    # Marked broken 2025-11-01 because it has failed on Hydra for nearly a year.

This also looks wrong.
