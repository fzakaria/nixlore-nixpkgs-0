From: "rumlenordstroem" <rumlenordstroem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] memos: 0.25.3 -> 0.26.1
Date: Mon, 06 Apr 2026 11:31:07 +0000
Message-ID: <489384.rc3039213112@nixpkgs.nixlore.dev>
In-Reply-To: <489384.rc3004859952@nixpkgs.nixlore.dev>
References: <489384@nixpkgs.nixlore.dev> <489384.rc3004859952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489384#discussion_r3039213112
X-GitHub-Login: rumlenordstroem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/memos.nix b/nixos/modules/services/misc/memos.nix
> @@ -1,198 +1,182 @@
> [...]
> +      memos = {
> +        inherit (cfg) group;
>          isSystemUser = true;
> -        group = cfg.group;
>        };
>      };
>  
>      users.groups = lib.mkIf (cfg.group == "memos") {

Same as for the user creation ^^
