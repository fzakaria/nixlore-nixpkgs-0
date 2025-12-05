From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: mark failing packages as broken
Date: Fri, 05 Dec 2025 22:10:34 +0000
Message-ID: <451447.rc2594114114@nixpkgs.nixlore.dev>
In-Reply-To: <451447.rc2593186127@nixpkgs.nixlore.dev>
References: <451447@nixpkgs.nixlore.dev> <451447.rc2593186127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451447#discussion_r2594114114
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/cygwin/w32api/default.nix b/pkgs/os-specific/cygwin/w32api/default.nix
> @@ -32,6 +32,8 @@
>      };
>  
>      meta = {
> +      # Marked broken 2025-11-28 because it has failed on Hydra for at least one year.

Noted; looks like 9dd0669e491ee8ce9064ab94a8301b189eabf075 post-dates my PR, which would explain why I missed it :).
