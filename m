From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: mark failing packages as broken
Date: Sun, 02 Nov 2025 13:48:18 +0000
Message-ID: <451447.rc2484823250@nixpkgs.nixlore.dev>
In-Reply-To: <451447.rc2484726862@nixpkgs.nixlore.dev>
References: <451447@nixpkgs.nixlore.dev> <451447.rc2484726862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451447#discussion_r2484823250
X-GitHub-Login: mdaniels5757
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

I've fixed the comment, but the marking broken is actually correct (both indradb-client and indradb-server are on my list).
