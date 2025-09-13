From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purple-matrix: drop
Date: Sat, 13 Sep 2025 02:35:38 +0000
Message-ID: <439346.rc2345769314@nixpkgs.nixlore.dev>
In-Reply-To: <439346.rc2316987534@nixpkgs.nixlore.dev>
References: <439346@nixpkgs.nixlore.dev> <439346.rc2316987534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439346#discussion_r2345769314
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1855,6 +1855,7 @@ mapAliases {
>    phlare = throw "'phlare' has been removed as the upstream project was archived."; # Added 2025-03-27
>    picom-next = picom; # Added 2024-02-13
>    pict-rs_0_3 = throw "pict-rs_0_3 has been removed, as it was an outdated version and no longer compiled"; # Added 2024-08-20
> +  pidginPackages.purple-matrix = purple-matrix;

This would need to go in the `pidginPackages` set behind `lib.optionalAttrs config.allowAliases`.
