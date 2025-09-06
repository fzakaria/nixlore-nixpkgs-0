From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] floorp: drop, replace with floorp-bin; init at 12.1.4
Date: Sat, 06 Sep 2025 20:31:03 +0000
Message-ID: <439994.rc2328356537@nixpkgs.nixlore.dev>
In-Reply-To: <439994.rc2327495331@nixpkgs.nixlore.dev>
References: <439994@nixpkgs.nixlore.dev> <439994.rc2327495331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439994#discussion_r2328356537
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -926,6 +926,8 @@ mapAliases {
>    forgejo-actions-runner = forgejo-runner; # Added 2024-04-04
>    fornalder = throw "'fornalder' has been removed as it is unmaintained upstream"; # Added 2025-01-25
>    foundationdb71 = throw "foundationdb71 has been removed; please upgrade to foundationdb73"; # Added 2024-12-28
> +  floorp = throw "floorp has been replaced with floorp-bin, as building from upstream sources has become unfeasible starting with version 12.x";

Added the date comment, thanks for noticing!

> Seems like this should be moved up a line above the comment about date of removal for the package below. 

Where exactly do you mean by this?
I've sorted them in alphabetically now, as I wasn't sure (and that seems to be the ~general approach there?)
